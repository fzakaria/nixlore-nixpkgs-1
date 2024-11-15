From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Fri, 15 Nov 2024 20:57:16 +0000
Message-ID: <355680.c2479911604@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2479911604
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I missed that you do `symlinkJoin`. Here is the right MRE flake that reproduces the issue

MRE flake.nix
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  outputs =
    { nixpkgs, ... }:
    let
      forAllSys = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all;
      overlayMyNeovim = prev: final: {
        myNeovim =
          let
            nvim-treesitter-with-grammars = final.symlinkJoin {
              name = "nvim-treesitter";
              paths =
                with final.vimPlugins;
                [
                  nvim-treesitter
                ]
                ++ nvim-treesitter.withAllGrammars.dependencies;
            };

            luaRC =
              final.writeText "init.lua" # lua
                ''
                  vim.schedule(function()
                    vim.g.mapleader = ' '
                    vim.g.maplocalleader = ' '

                    require("nvim-treesitter.configs").setup({
                      auto_install = false,
                      highlight = {
                        enable = true
                      },
                    })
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
              packages.all.start = with final.vimPlugins; [
                nvim-treesitter-with-grammars
                orgmode
              ];
              packages.all.opt =
                with final.vimPlugins;
                [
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
Also, I think this function can be simplified to
```nix
  findDependenciesRecursively = plugins: if plugins == [] then [] else let
    # reverse so lib.unique prefers the last duplicate plugin instead of the first one
    getPluginDependencies = plugin: lib.reverseList (plugin.dependencies or []);
  in
    lib.unique ((
      findDependenciesRecursively (lib.concatLists (map getPluginDependencies plugins))
    ) ++ plugins);
```
No need to reiterate the list for reversing so many times. Also, this returns a reversed list of plugins, but it shouldn't matter?
