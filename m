From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sun, 23 Feb 2025 10:12:42 +0000
Message-ID: <384150.rc1966731546@nixpkgs.nixlore.dev>
In-Reply-To: <384150.rc1966447514@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.rc1966447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1966731546
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -95,6 +98,7 @@ stdenv.mkDerivation rec {
>    makeFlags = optionals (debug) [ "CFLAGS+=-Og" "CFLAGS+=-ggdb" ];

Yup, this makes sense. Sorry for setting you off on a wild goose chase.
It might also be possible to use `CMAKE_{C,CXX}_FLAGS` for this. I hope there wasn't some very specific reason why this was previously done by passing `CFLAGS` as make parameter.

debug flags are as expected (snippet from the build log):

```
/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/g++ -DDEBUG ..... -DKICAD_STDLIB_DEBUG ..... -I...... -Og -ggdb ...... -o libs/kimath/CMakeFiles/kimath.dir/src/md5_hash.cpp.o -c /build/source/libs/kimath/src/md5_hash.cpp
```
