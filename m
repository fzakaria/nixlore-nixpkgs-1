From: "0poss" <0poss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc 1.73.0 (cross-compilation)
Date: Sat, 16 Dec 2023 21:51:08 +0000
Message-ID: <271736.c1858937490@nixpkgs.nixlore.dev>
In-Reply-To: <271736@nixpkgs.nixlore.dev>
References: <271736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271736#issuecomment-1858937490
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be coming from the usage of a `rustc` that is wrapped with a `--sysroot` argument :
```bash
[nix-shell:/tmp/rustc-1.73.0-src]$ bat -pp /nix/store/qsjr7lfkl0di969qhq6jp7dma1p3wd53-riscv64-unknown-linux-gnu-rustc-1.73.0/bin/rustc
#! /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash -e
exec "/nix/store/hywr2z0bbf7vrhii1bwp09xcinmzy3n4-rustc-1.73.0/bin/rustc"  --sysroot /nix/store/qsjr7lfkl0di969qhq6jp7dma1p3wd53-riscv64-unknown-linux-gnu-rustc-1.73.0 "$@"
```
An additional `--sysroot` is added when this `rustc` is invoked during `rustc`'s bootstraping (I _think_ during stage 1 ?) which collides with the wrapped argument.

I don't know anything about `rustc`'s bootstraping, and even less so in Nix.

@alyssais seems to have commited on this, could you maybe take a quick peek ?
