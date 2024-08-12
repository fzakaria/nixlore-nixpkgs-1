From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: neovim-fhs
Date: Mon, 12 Aug 2024 19:01:16 +0000
Message-ID: <281219.c2284713258@nixpkgs.nixlore.dev>
In-Reply-To: <281219@nixpkgs.nixlore.dev>
References: <281219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281219#issuecomment-2284713258
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made the pr, after some testing with my personal config, if anyone is looking to use mason.nvim in the meantime here is my personal neovim package build.

```nix
{
  lib,
  wrapNeovimUnstable,
  neovim-unwrapped,
  neovimUtils,
  lua5_1,
  luarocks,
  clang,
  pkg-config,
  cargo,
  buildFHSEnv,
  bundled ? true,
}: let
  nvim = let
    config = let
      extraPackages = [
        # Rocks.nvim deps
        lua5_1
        luarocks
        clang
        pkg-config
        cargo
      ];
    in
      neovimUtils.makeNeovimConfig
      {
        withPython3 = false;
        withRuby = false;
        withNodeJs = false;

        extraLuaPackages = p:
          with p; [
            magick
          ];

        inherit extraPackages;

        customRC =
          if bundled
          then ''
            set runtimepath^=${../../.}
            source ${../../.}/init.lua
          ''
          else ''
            set runtimepath^=~/.nvim
            set runtimepath-=~/.config/nvim
            source ~/.nvim/init.lua
          '';
      }
      // {
        wrapperArgs = [
          "--prefix"
          "PATH"
          ":"
          "${lib.makeBinPath extraPackages}"
        ];
      };
  in
    wrapNeovimUnstable neovim-unwrapped config;
in
  buildFHSEnv {
    name = "nvim-fhs";
    targetPkgs = pkgs: [
      nvim
    ];

    runScript = ''
      nvim
    '';
  }

```
