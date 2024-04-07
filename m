From: "bryceberger" <bryceberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame: unstable-2024-02-29 -> unstable-2024-04-01
Date: Sun, 07 Apr 2024 00:02:11 +0000
Message-ID: <301720.c2041237608@nixpkgs.nixlore.dev>
In-Reply-To: <301720@nixpkgs.nixlore.dev>
References: <301720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301720#issuecomment-2041237608
X-GitHub-Login: bryceberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash appears to be incorrect.

`flake.nix`:
```
{
  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/1f4ddbfee6e4f4a8f3c7bbed8cb97aa533093dad";
    };
  };
  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    packages.${system}.default = pkgs.libretro.mame;
  };
}
```

output:
```
error: hash mismatch in fixed-output derivation '/nix/store/fb3piilq3skzyxyy4immxlvs39r54qz5-source.drv':
         specified: sha256-P5Hunw1o0C29/YsOu7tmR/oY2sbL2qTmY6RoJ56bTzI=
            got:    sha256-YlnW5v8Slz/w/AHwWzJ7ZszFic/W0wth2nOZVOD7yxs=
error: 1 dependencies of derivation '/nix/store/3kis4zav3scplrwk0r8gxmvrvv2fmdbz-libretro-mame-unstable-2024-04-01.drv' failed to build
```
