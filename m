From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 23:17:54 +0000
Message-ID: <395991.c2779889178@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2779889178
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for your testing convenience. But yeah, I dont actually use this wrapper, so whatever decision is made, its all yours. I was just bringing it up. I, for one, think its a good idea, but am completely ambivalent on --set vs --set-default.

```nix
{
  inputs = {
    nixpkgs = {
      url = "github:BirdeeHub/nixpkgs/vim_o_exrc_support";
    };
    neovim-nightly = {
      url = "github:nix-community/neovim-nightly-overlay";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { nixpkgs, neovim-nightly, ...}@inputs: let
    overlayMyNeovim = prev: final: {
      myNeovim = let
        luaRC = final.writeText "init.lua" ''
          require('onedark').setup { style = 'darker', }
          require('onedark').load()
          vim.cmd.colorscheme('onedark')

          vim.o.exrc = true

          require("nvim-treesitter.configs").setup({
              auto_install = false,
              highlight = {
                  enable = true
              },
          })
        '';
      in
      final.wrapNeovim final.neovim-unwrapped {
        configure = {
          customRC = ''lua dofile("${luaRC}")'';
          packages.all.start = with final.vimPlugins; [ 
            nvim-treesitter.withAllGrammars
            onedark-nvim
          ];
          packages.all.opt = with final.vimPlugins; [
          ];
        };
        # extraMakeWrapperArgs = builtins.concatStringsSep " " [
        #   ''--prefix PATH : "${final.lib.makeBinPath (with final; [ stdenv.cc.cc ])}"''
        # ];
        # extraLuaPackages = (_: []);
        # extraPythonPackages = (_: []);
        # withPython3 = true;
        # extraPython3Packages = (_: []);
        # withNodeJs = false;
        # withRuby = true;
        # vimAlias = false;
        # viAlias = false;
        # extraName = "";
      };
    };
    forAllSys = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all;
  in 
  {
    packages = forAllSys (system: let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ overlayMyNeovim ];
      };
      pkgs_nightly = import nixpkgs {
        inherit system;
        overlays = [ neovim-nightly.overlays.default overlayMyNeovim ];
      };
    in
    {
      default = pkgs.myNeovim;
      nightly = pkgs_nightly.myNeovim;
    });
  };
}
```
