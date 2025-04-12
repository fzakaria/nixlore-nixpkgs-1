From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Sat, 12 Apr 2025 15:19:01 +0000
Message-ID: <385908.c2798871979@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2798871979
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao , `gcc-arm-embedded` and `pkgsCross.arm{,hf}-embedded` are not the same. The former supports multiple ARM architectures, but the latter only supports one architecture. For example, when I try to compile my project for Cortex-M33, I get:
```
error: conflicting CPU architectures ARM v4T vs ARM v8-M.mainline
```
This error happens because the toolchain's runtime is only available for ARM v4T (`pkgsCross.arm-embedded`) or ARM v5T (`pkgsCross.armhf-embedded`). ARM's GCC supports 20 thumb configurations (see `/nix/store/h5h5ppbyvs1w1fdjz8mywphkpx3cf2n2-gcc-arm-embedded-12.3.rel1/arm-none-eabi/lib/thumb/`). And for each configuration, it supports newlib and newlib-nano. Thus, having a Nix toolchain per ARM CPU architecture is simply not a realistic approach.

So this pull-request should probably be re-opened.
