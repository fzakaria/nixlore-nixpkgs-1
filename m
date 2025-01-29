From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 29 Jan 2025 18:47:19 +0000
Message-ID: <370750.c2622555711@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2622555711
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-unknown-linux-gnu-nolibc-gcc-14-20241116` (part of normal pkgsCross.aarch64-multiplatform.stdenv I think) broke as: ([full log](https://paste.fliegendewurst.eu/b8H-Mc.log))

```
ERROR: noBrokenSymlinks: the symlink
/nix/store/iqfkw48rzz7645n09k5w7najndavir5h-aarch64-unknown-linux-gnu-nolibc-gcc-14-20241116
/aarch64-unknown-linux-gnu/lib64
points to a missing target
/nix/store/iqfkw48rzz7645n09k5w7najndavir5h-aarch64-unknown-linux-gnu-nolibc-gcc-14-20241116
/aarch64-unknown-linux-gnu/lib
```

File: `pkgs/development/compilers/gcc/default.nix`

(possible fix: #378569)
