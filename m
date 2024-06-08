From: "dianqk" <dianqk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 11:40:01 +0000
Message-ID: <314268.c2156000588@nixpkgs.nixlore.dev>
In-Reply-To: <314268@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#issuecomment-2156000588
X-GitHub-Login: dianqk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far the 32-bit headers still seem to be corrupted:
> 
> ```
> % file ./rustc
> ./rustc: ELF 32-bit LSB pie executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
> % ./rustc
> zsh: accessing a corrupted shared library: ./rustc
> ```
> 
> I now actually doubt, this ever worked because we are trying to use the 64-bit link-loader for a 32-bit executable.

I can use `rustup`  of the master branch or the PR to build `pkgsi686Linux.rustup` on x86-64, and then use `rustup` to install `rustc` for `x86-64` to reproduce a similar issue.
