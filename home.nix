{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "ianis";
  home.homeDirectory = "/home/ianis";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.

  home.packages = with pkgs; [
    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    (writeShellScriptBin "my-hello" ''
      echo "Hello, ${config.home.username}!"
    '')
  ];

  dconf.settings = {
    "org/gnome/desktop/wm/preferences" = {
      button-layout = "";
    };
    "org/gnome/desktop/interface" = {
      gtk-theme = "Arc-Dark";
    };
  };

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
		".vimrc".text = ''
set nocompatible

call plug#begin()
Plug 'sheerun/vim-polyglot'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'https://github.com/nordtheme/vim'
Plug 'https://github.com/morhetz/gruvbox'
call plug#end()

syntax on

let g:c_syntax_for_h = 1
let g:c_no_curly_error = 1

let g:airline_powerline_fonts = 1

let g:airline#extensions#tabline#enabled = 1

let g:airline#extensions#tabline#left_sep = ' '
let g:airline#extensions#tabline#left_alt_sep = '\'

let g:airline#extensions#tabline#formatter = 'default'

set noshowmode

set termguicolors

colorscheme gruvbox

set background=dark

set number
set relativenumber
set shiftwidth=2
set tabstop=2
set expandtab
set mouse=a
set smartcase
set scrolloff=5
set incsearch
set hlsearch

set noerrorbells

nnoremap x "_x

nnoremap <Leader>w :%s/\<<C-r><C-w>\>//g<Left><Left>

nnoremap <F9> :w <CR> :!clear; g++ -g -ggdb -O0 -fsanitize=address -std=c++17 -Wall -Wextra -Wno-unused-const-variable -DLOCAL -o %< % && time ./%< <CR>

nnoremap <C-l> :noh <CR>

let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"

let t:is_transparent = 0
function! Toggle_transparent()
    if t:is_transparent == 0
        hi Normal guibg=NONE ctermbg=NONE
        let t:is_transparent = 1
    else
        set background=dark
        let t:is_transparent = 0
    endif
endfunction
call Toggle_transparent()
'';

    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };
  
  wayland.windowManager.sway = {
    enable = true;
    systemd.variables = ["--all"];
    config = {
      terminal = "alacritty";
      modifier = "Mod4";
      menu = "tofi-drun";
      output = {
        "*" = {
          mode = "2880x1800@120Hz";
          scale = "1.6";
        };
      };

      input = {
        "type:keyboard" = {
         repeat_rate = "50";
         repeat_delay = "300";
         xkb_layout = "ro";
       };

        "type:pointer" = {
           accel_profile = "flat";
           pointer_accel = "0";
        };

        "type:touchpad" = {
           natural_scroll = "on";
           scroll_factor = "0.5";
           click_method = "clickfinger";
           dwt = "off";
        };
      };

      bars = [
        {
          command = "swaybar";
          statusCommand = "while /home/ianis/scripts/bar; do sleep 1; done";

          colors = {
            background = "#323232";
            statusline = "#ffffff";
            separator  = "#666666";
            focusedWorkspace  = { border = "#4c7899"; background = "#285577"; text = "#ffffff"; };
            activeWorkspace   = { border = "#333333"; background = "#5f676a"; text = "#ffffff"; };
            inactiveWorkspace = { border = "#333333"; background = "#222222"; text = "#888888"; };
            urgentWorkspace   = { border = "#2f343a"; background = "#900000"; text = "#ffffff"; };
            bindingMode       = { border = "#2f343a"; background = "#900000"; text = "#ffffff"; };
          };

          extraConfig = ''
            workspace_min_width 35
          '';


         # colors = {
         #   background = "#222222";
         #   statusline = "#ffffff";
         #   separator = "#888888";
         #   focusedWorkspace = { background = "#285577"; text = "#ffffff"; };
         #   activeWorkspace = { background = "#5f676a"; text = "#ffffff"; };
         #   inactiveWorkspace = { background = "#222222"; text = "#888888"; };
         #   urgentWorkspace = { background = "#900000"; text = "#ffffff"; };
         #   bindingMode = { background = "#2f343a"; text = "#ffffff"; };
         # };

          # Position of the bar: top or bottom
          position = "top";

          # you could set other things too, e.g. font
          fonts = { names = ["JetBrains Mono"]; size = 13.0; };
        }
      ];
      fonts = { names = ["JetBrains Mono"]; size = 13.0; };
    };
  };

  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme; 
    size = 32;
  };


  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/ianis/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "vim";
  };
  
  home.sessionPath = ["/home/ianis/scripts"];

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
