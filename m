From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Sun, 21 Jan 2024 14:33:11 +0000
Message-ID: <282286.c1902649474@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1902649474
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, the flatpak solution was to just pass env vars so it builds the neon target only on aarch64 https://github.com/flathub/dev.geopjr.Collision/blob/master/dev.geopjr.Collision.yaml#L43-L47

Hi, GeopJr. Thank you for your help. Unfortunately, `crystal2nix`, which is used for collecting `collision` dependencies doesn't run post_install targets in `shard.yaml` from `blake3.cr`. This is because in nix all packages are isolated from each other and in order to execute custom package build scripts, you will have to create an additional build environment in which `gcc` would be.
In other words, whatever I write in the blake3.cr's `Makefile`, it won't run. It works on `x86_64` because your repository contains prebuild [libblake3.a](https://github.com/GeopJr/blake3.cr/blob/main/blake3c/libblake3.a).
The only solution I found is to write a custom build script and package `blake3.cr` together with `collision`.
Something like this:
```bash
    if [ "$ARCH" == "x86_64" ]; then
        make -f ../build/Makefile
    elif [ "$ARCH" == "aarch64" ]; then
        BLAKE3_USE_NEON=1 make -f ../build/Makefile blake3_neon.o
    else
        echo "Unsupported architecture: $ARCH"
        cd ..
        exit 1
    fi
```
