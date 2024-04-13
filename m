From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Define gccFromSrc to allow building gcc from a source
Date: Sat, 13 Apr 2024 15:15:42 +0000
Message-ID: <303514.c2053674406@nixpkgs.nixlore.dev>
In-Reply-To: <303514@nixpkgs.nixlore.dev>
References: <303514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303514#issuecomment-2053674406
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a specific use-case in mind which is not covered by a gcc13 override?

Thanks for the feedback.

I'm still pretty new to Nix (only started about a month ago) so some things I'm still trying to understand.

I did initially try to re-use the `gcc13` derivation with overrides but I couldn't get it to work. What I was missing was that it is necessary to take into account the wrapper and actually modify the underlying `.cc` derivation.

With that change, it seems sufficient to use overrides on `gcc13` for what I was trying to achieve so I'll close this PR.

The remaining difference with the PR versus overriding `gcc13` is that modifying the `nativeBuildInputs` does not seem to work correctly with splicing.

For example, to recreate my example above, the `nativeBuildInputs` for `pkgsCross` must also be changed (see below) because now the `flex` package it includes is for a `riscv64`-host when it should be for the native-host. Maybe there is a better way to handle that issue also?

```nix
{
  nixpkgs.overlays = [
    (final: prev:
      {
        # default-gcc-version = 14;
        gcc_latest = final.gcc14;
        gcc14 = prev.wrapCC (prev.gcc13.cc.overrideAttrs (oldAttrs:
          let snapshot = "20240407"; in
          rec {
            name = "gcc-${version}";
            version = "14.0.0-dev.${snapshot}";
            passthru = oldAttrs.passthru // { inherit version; };
            src = prev.stdenv.fetchurlBoot {
              url = "https://gcc.gnu.org/pub/gcc/snapshots/LATEST-14/gcc-14-${snapshot}.tar.xz";
              hash = "sha256-18uvcOoe1UHI2laXljf80zGBRZ9YIXN2ynSVpg7QqmU=";
            };
            nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ prev.flex ];
            patches = prev.lib.filter
              (patch: !prev.lib.hasSuffix "ICE-PR110280.patch" (builtins.baseNameOf patch))
              oldAttrs.patches;
          }));
        gcc14Stdenv = prev.overrideCC final.gccStdenv final.gcc14;
      })
    (_final: prev: {
      pkgsCross = lib.mapAttrs
        (_name: value: value // {
          gcc14 = prev.wrapCC ((value.gcc14.cc.override {
            # NOTE: needed to build `libstdc++-v3` since it uses `std=gnu++26` which `13.2.0`
            # doesn't support, and local `xgcc` doesn't get built when `buildPlatform !=
            # hostPlatform`.
            stdenv = prev.overrideCC value.stdenv value.buildPackages.gcc14;
          }).overrideAttrs (oldAttrs: {
            # NOTE: the included `flex` package is for the wrong host architecture so we need to replace it.
            nativeBuildInputs = prev.lib.filter (p: p.pname != "flex") oldAttrs.nativeBuildInputs ++ [ prev.buildPackages.flex ];
          }));
        })
        prev.pkgsCross;
    })
  ];

  environment.systemPackages = with pkgs; [
    pkgsCross.riscv64.buildPackages.gcc14
    pkgsCross.riscv64.gcc14
  ];
}
```
