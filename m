From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Sat, 24 Aug 2024 20:19:04 +0000
Message-ID: <332580.c2308526316@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2308526316
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 
@MangoIV 
@humemm 

Minimal reproduction.

`nix run` this flake from this comment, use it to look at this flake. The error occurs on enter, and every edit.

Hopefully this helps clear up whats being discussed.

To be even more clear, this should, and does, put the grammars in start and on the rtp, and the nvim-treesitter plugin in opt.

nvim-treesitter isnt supposed to be required to load grammars. So this should be 100% fine.

But it isnt. Whats more, it worked right before the patch, as can be shown by using the hash below.

Basically, if we are going to copy them, we cannot just copy them, we must go deeper as well and figure out exactly how they were being resolved before. But idk where to look, im still semi new around here. I did try, I looked through all the nixpkgs section for it I thought but its likely I missed it due to unfamiliarity.

I know from my experience messing with writing a lazy.nvim wrapper, that if your grammars are not before `vim.fn.fnamemodify(vim.v.progpath, ":p:h:h") .. "/lib/nvim"` in the rtp you can experience collisions with the builtins, but this is a different problem (possibly related, but still different, because in this case they ARE before it), and a different error, and it definitely happens right after the patch and not right before the patch.

```nix
{
  inputs = {
    nixpkgs = {
      # commit from immediately before PR in question, if chosen instead, no bug
      # url = "github:nixos/nixpkgs/19581e2ce8bc43f898ef724f8072ebf62bebb325";
      url = "github:nixos/nixpkgs/nixpkgs-unstable";
    };
    neovim = {
      # It happens regardless of nightly, you can try too if you want.
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { nixpkgs, neovim, ...}: let
    forAllSys = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all;
    overlayMyNeovim = prev: final: {
      myNeovim = let
        luaRC = final.writeText "init.lua" /*lua*/''
          vim.schedule(function()
            vim.cmd("packadd nvim-treesitter");
            require("nvim-treesitter.configs").setup({
              auto_install = false,
              highlight = {
                enable = true
              },
            })
          end)
        '';
      in
      final.wrapNeovim final.neovim {
        configure = {
          customRC = ''lua dofile("${luaRC}")'';
          packages.all.start = with final.vimPlugins; [ 
          ];
          packages.all.opt = with final.vimPlugins; [
            nvim-treesitter.withAllGrammars
          ];
        };
        extraMakeWrapperArgs = ''--prefix PATH : "${final.lib.makeBinPath (with final; [ stdenv.cc.cc ])}"'';
      };
    };
  in 
  {
    packages = forAllSys (system: let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ neovim.overlays.default overlayMyNeovim ];
      };
      in
      { default = pkgs.myNeovim; });
  };
}
```
