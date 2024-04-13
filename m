From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Define gccFromSrc to allow building gcc from a source
Date: Sat, 13 Apr 2024 11:13:12 +0000
Message-ID: <303514.r1999239622@nixpkgs.nixlore.dev>
In-Reply-To: <303514@nixpkgs.nixlore.dev>
References: <303514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303514#pullrequestreview-1999239622
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also updates some parts of the gcc definitions slightly to account for upcoming version 14. Basically the only real change necessary is that flex needs to be provided as an input.

I'm ~95% sure that flex is only needed for development versions and that the gcc 14 release tarball will come with a pre-generated lexer.

I am wondering why you do not simply override the gcc13 derivation? Since I wanted to do something like this anyway, I played with it a bit this morning and defined the following overlay:

```nix
self: super:
{
  default-gcc-version = 14;
  gcc_latest = self.gcc14;
  gcc14 = super.lowPrio (super.wrapCC (super.gcc13.cc.overrideAttrs (oldAttrs:
    let snapshot = "20240407"; in
    rec {
      name = "gcc-${version}";
      version = "14.0.0-dev.${snapshot}";
      passthru = oldAttrs.passthru // { inherit version; };
      src = super.stdenv.fetchurlBoot {
        url = "https://gcc.gnu.org/pub/gcc/snapshots/LATEST-14/gcc-14-${snapshot}.tar.xz";
        hash = "sha256-18uvcOoe1UHI2laXljf80zGBRZ9YIXN2ynSVpg7QqmU=";
      };
      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ super.flex ];
      patches = super.lib.filter
        (patch: !super.lib.hasSuffix "ICE-PR110280.patch" (builtins.baseNameOf patch))
        oldAttrs.patches;
    })));
  gcc14Stdenv = super.overrideCC self.gccStdenv self.gcc14;
}
```

The filtering of patches is a bit ugly, but whatever. This allowed me to build a complete stdenv with gcc14.

```
$ gcc --version
gcc (GCC) 14.0.1 20240405 (experimental)
Copyright (C) 2024 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
```

Do you have a specific use-case in mind which is not covered by a gcc13 override?
