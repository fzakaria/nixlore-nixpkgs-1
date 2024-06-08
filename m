From: "dianqk" <dianqk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 10:27:02 +0000
Message-ID: <314268.c2155979490@nixpkgs.nixlore.dev>
In-Reply-To: <314268@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#issuecomment-2155979490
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

Is `rustup` used to install `rustc` on the i686 platform? It is not common practice to use `rustup` on the x86-64 platform to install the i686 toolchain. I think we only need to ensure that `rustup` on i686 can successfully install and run rustc.
