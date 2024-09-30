From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Mon, 30 Sep 2024 22:02:35 +0000
Message-ID: <344849.c2384260372@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2384260372
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont have any koka code to test with, need to find some first XD but if I do it manually with the original PR, AND also if I do it automatically with either of my suggested changes in the comments I left, I can at least confirm that one has its queries copied and the others do not, as intended.

To test, I installed my queries like so. For the manual one in the original PR, I did it like this

```nix
        ((pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-koka).overrideAttrs { installQueries = true; })
        nvim-treesitter.withAllGrammars
```

for the automatic ones, I did it like this

```nix
        (nvim-treesitter.withPlugins (plugins: [
          pkgs.tree-sitter-grammars.tree-sitter-koka
        ] ++ nvim-treesitter.allGrammars))
```

I tested them in the following flake.nix

```nix
{
  description = ''
    A minimal configuration skeleton for nvim
    using pkgs.wrapNeovim for use in making minimal
    reproduction cases for bug reports to nixpkgs.
  '';
  inputs = {
    nixpkgs = {
      url = "github:PerchunPak/nixpkgs/end-nvim-treesitter-queries-saga";
    };
    neovim-nightly = {
      url = "github:nix-community/neovim-nightly-overlay";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { nixpkgs, neovim-nightly, nixToLua, ...}@inputs: let
    forAllSys = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all;
    extraOverlays = [];
    overlayMyNeovim = nvim: prev: final: {
      myNeovim = let
        luaRC = final.writeText "init.lua" ''
          vim.cmd('syntax off') -- so that we know the highlighting is from treesitter
          vim.filetype.add {
            extension = {
              kk = "koka",
              koka = "koka",
            }
          }
          require("nvim-treesitter.configs").setup({
            auto_install = false,
            highlight = {
              enable = true
            },
          })
        '';
      in
      final.wrapNeovim (if nvim != null then nvim else final.neovim-unwrapped) {
        configure = {
          customRC = ''lua dofile("${luaRC}")'';
          packages.all.start = with final.vimPlugins; [
            ((pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-koka).overrideAttrs { installQueries = true; })
            nvim-treesitter.withAllGrammars
          ];
          packages.all.opt = with final.vimPlugins; [
          ];
        };
        extraMakeWrapperArgs = builtins.concatStringsSep " " [
          ''--prefix PATH : "${final.lib.makeBinPath (with final; [ stdenv.cc.cc ])}"''
        ];
        extraLuaPackages = (_: []);
        extraPythonPackages = (_: []);
        withPython3 = true;
        extraPython3Packages = (_: []);
        withNodeJs = false;
        withRuby = true;
        vimAlias = false;
        viAlias = false;
        extraName = "";
      };
    };
  in 
  {
    packages = forAllSys (system: let
      configuredNvimOverlay = extraOverlays ++ [ (overlayMyNeovim null) ];
      configuredNvimNightlyOverlay = extraOverlays ++ [ (overlayMyNeovim neovim-nightly.packages.${system}.neovim) ];
      pkgs = import nixpkgs {
        inherit system;
        overlays = configuredNvimOverlay;
      };
      pkgs_nightly = import nixpkgs {
        inherit system;
        overlays = configuredNvimNightlyOverlay;
      };
    in
    {
      default = pkgs.myNeovim;
      nightly = pkgs_nightly.myNeovim;
    });
  };
}
```
