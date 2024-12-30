From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable compiler runtime-test for cmake when cross-compiling to None platform.
Date: Mon, 30 Dec 2024 21:12:30 +0000
Message-ID: <283623.c2565921314@nixpkgs.nixlore.dev>
In-Reply-To: <283623@nixpkgs.nixlore.dev>
References: <283623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283623#issuecomment-2565921314
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsCross.arm-embedded.magic-enum does not build with this. do you have another example to show it working?

Yea, magic-enum also builds tests and examples which fail when building for "None" platform.

This should work:
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    {
      packages.x86_64-linux =
        let
          orig-pkgs = nixpkgs.legacyPackages.x86_64-linux;
          pkgs = import
            (orig-pkgs.applyPatches {
              name = "nixpkgs-patched";
              src = nixpkgs;
              patches = [
                (orig-pkgs.fetchpatch {
                  url = "https://github.com/liarokapisv/nixpkgs/commit/afd044548fe0312d5f49df730115645256829ed8.patch";
                  hash = "sha256-1mXLzy8HoiS8G4gfgAOf7HgJLwGQcvSudY+uQfJ6D/4=";
                })
              ];
            })
            {
              system = "x86_64-linux";
            };
        in
        {
          default = pkgs.pkgsCross.arm-embedded.magic-enum.overrideAttrs ({ cmakeFlags ? [ ], ... }: {
            cmakeFlags = cmakeFlags ++ [
              "-DMAGIC_ENUM_OPT_BUILD_EXAMPLES=OFF"
              "-DMAGIC_ENUM_OPT_BUILD_TESTS=OFF"
            ];
          });
        };
    };
}

```
