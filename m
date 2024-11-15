From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Fri, 15 Nov 2024 10:21:55 +0000
Message-ID: <355680.c2478494226@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2478494226
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I cannot reproduce the issue on nixos-unstable (24f0d4acd634792badd6470134c387a3b039dace) but with this PR cherry-picked, no grammars are installed

Wrong MRE flake
```nix
# flake.nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  outputs =
    { nixpkgs, ... }:
    let
      forAllSys = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all;
      overlayMyNeovim = prev: final: {
        myNeovim =
          let
            luaRC =
              final.writeText "init.lua" # lua
                ''
                  vim.schedule(function()
                    vim.g.mapleader = ' '
                    vim.g.maplocalleader = ' '

                    vim.cmd("packadd nvim-treesitter");
                    require("nvim-treesitter.configs").setup({
                      auto_install = false,
                      highlight = {
                        enable = true
                      },
                    })
                    vim.cmd("packadd orgmode");
                    require('orgmode').setup({
                      org_agenda_files = '~/orgfiles/**/*',
                      org_default_notes_file = '~/orgfiles/refile.org',
                    })
                  end)
                '';
          in
          final.wrapNeovim final.neovim-unwrapped {
            configure = {
              customRC = ''lua dofile("${luaRC}")'';
              packages.all.start =
                with final.vimPlugins;
                [
                ];
              packages.all.opt = with final.vimPlugins; [
                nvim-treesitter.withAllGrammars
                orgmode
              ];
            };
            extraMakeWrapperArgs = ''--prefix PATH : "${
              final.lib.makeBinPath (with final; [ stdenv.cc.cc ])
            }"'';
          };
      };
    in
    {
      packages = forAllSys (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ overlayMyNeovim ];
          };
        in
        {
          default = pkgs.myNeovim;
        }
      );
    };
}
```
```
nix build .#default --override-input nixpkgs ~/dev/nixpkgs/pr-355680
```
