From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mplayer fails to build on nixpkgs-unstable
Date: Fri, 27 Dec 2024 21:58:29 +0000
Message-ID: <368654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368654
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using mplayer from nixpkgs-unstable, the install process tries to build that package and fails.

## Steps To Reproduce

Steps to reproduce the behavior:

1. ask to install package in environment.systemPackages = { ... mplayer ...};
2. rebuild the configuration (using flakes or normal module system)
3. the build fails with the following message:

```bash
mplayer.c: In function 'main':
mplayer.c:3541:41: error: passing argument 2 of 'stream_write_buffer' from incompatible pointer type [-Wincompatible-pointer-types]
 3541 |                 stream_write_buffer(os, &in_size, 4);
      |                                         ^~~~~~~~
      |                                         |
      |                                         int *
In file included from ./mp_core.h:26,
                 from gui/interface.h:23,
                 from mplayer.c:73:

```

## Expected behavior

MPlayer should just build and be installed.

## Additional context

I was able to fix the build with the following override:

```nix
    overlays = [
      (final: prev: {
        mplayer = prev.mplayer.overrideAttrs (old: {
          NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types -Wno-implicit-function-declaration -Wno-int-conversion";
        });
      })
    ];
```

The CFlags were copied from Arch's PKGBUILD for mplayer.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241226.16e0462`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/p1d975z66yq3a4ba27cjz7l7r1jmqpji-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368654
