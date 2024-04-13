From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Define gccFromSrc to allow building gcc from a source
Date: Sat, 13 Apr 2024 18:52:00 +0000
Message-ID: <303514.c2053730247@nixpkgs.nixlore.dev>
In-Reply-To: <303514@nixpkgs.nixlore.dev>
References: <303514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303514#issuecomment-2053730247
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more experimentation I figured out how to address the last issue I mentioned, where the splicing was not working correctly.

The fix was to change the inclusion of `flex` to `buildPackages.flex`, in other words change the line in @skeuchel example:

```nix
nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ super.flex ];
```

to

```nix
nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ super.buildPackages.flex ];
```

It's also possible to do the `stdenv` override in the original package by using a conditional to check for the platforms.

So the full working example with cross-compilation looks like this:

```nix
{
  nixpkgs.overlays = [
    (final: prev:
      {
        gcc_latest = final.gcc14;
        gcc14 = prev.wrapCC ((prev.gcc13.cc.override (self: {
          stdenv =
            if self.stdenv.buildPlatform == self.stdenv.hostPlatform
            then self.stdenv
            # NOTE: needed to build `libstdc++-v3` since it uses `std=gnu++26` which `13.2.0`
            # doesn't support, and local `xgcc` doesn't get built when `buildPlatform !=
            # hostPlatform`.
            else prev.overrideCC self.stdenv final.buildPackages.gcc14;
        })).overrideAttrs (oldAttrs:
          let snapshot = "20240407"; in
          rec {
            name = "gcc-${version}";
            version = "14.0.0-dev.${snapshot}";
            passthru = oldAttrs.passthru // { inherit version; };
            src = prev.stdenv.fetchurlBoot {
              url = "https://gcc.gnu.org/pub/gcc/snapshots/LATEST-14/gcc-14-${snapshot}.tar.xz";
              hash = "sha256-18uvcOoe1UHI2laXljf80zGBRZ9YIXN2ynSVpg7QqmU=";
            };
            nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ prev.buildPackages.flex ];
            patches = prev.lib.filter
              (patch: !prev.lib.hasSuffix "ICE-PR110280.patch" (builtins.baseNameOf patch))
              oldAttrs.patches;
          }));
        gcc14Stdenv = prev.overrideCC final.gccStdenv final.gcc14;
      })
  ];

  environment.systemPackages = with pkgs; [
    pkgsCross.riscv64.buildPackages.gcc14
    pkgsCross.riscv64.gcc14
  ];
}
```
