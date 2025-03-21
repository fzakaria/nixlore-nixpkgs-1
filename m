From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: fix btrfs images
Date: Fri, 21 Mar 2025 20:10:16 +0000
Message-ID: <378579.c2744349758@nixpkgs.nixlore.dev>
In-Reply-To: <378579@nixpkgs.nixlore.dev>
References: <378579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378579#issuecomment-2744349758
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Electrostasy: Cross compilation doesn't get cached, because `binfmt` makes it non deterministic 😅
> 
> These days, i build a small image with reparted, using cross compilation, and then at runtime, will fetch packages from the cache.

If I understand correctly, vast majority of cross-compiled store paths are not cached because the derivations are different when cross compiling (different compilers etc.); only compiler toolchains and other such packages are cached, `binfmt` is not involved in cross-compilation.

`binfmt` with `qemu-user` emulates the CPU architecture, which means I get to use the cache this way (store paths are the same as natively built), but it is a bit slower due to emulation. Not sure what you mean about it being nondeterministic, though.

In the end I decided to build my aarch64-linux repart images on an aarch64-linux machine remotely (or otherwise use a [patched QEMU](https://github.com/Electrostasy/dots/commit/304d2fb0cca70206b50e35775839204e63ef2f8a) for `binfmt`, it's still quite fast for my usecase).
