From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: use `targetPlatform` to detect `pkgsLLVM`, unbreak with LLVM and musl
Date: Sun, 09 Feb 2025 20:18:31 +0000
Message-ID: <379632.c2646568024@nixpkgs.nixlore.dev>
In-Reply-To: <379632@nixpkgs.nixlore.dev>
References: <379632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379632#issuecomment-2646568024
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is based on somewhat of a misconception. The linked comment reads:

> Systems without a GNU userland shouldn't use the *-linux-unknown-gnu toolchains, which explicitly require a GNU userland. Your supposed to use *-linux-unknown-musl.

But this is in the context of someone using a (Musl‐based) Alpine system, and LLVM is only mentioned in the context of Gentoo’s `llvm-musl` profile. The intended meaning is not “systems without [a GCC‐based compilation toolchain]”, but “systems without [a glibc‐based runtime]”. (Following discussion reveals that the reporter was actually using `*-linux-unknown-musl` and the whole thing was a miscommunication.)

`pkgsLLVM` should be largely orthogonal to glibc vs. Musl. (I suspect the reason it’s working with Musl is due to Rust’s conflation of Musl with static‐linking‐by‐default or something?) I don’t think it’s the case that Rust only supports Musl when using an LLVM‐based compilation toolchain, and that wouldn’t make much sense. I think that the correct alternative to this and https://github.com/NixOS/nixpkgs/pull/330037 would be to pass the appropriate target flags to make Rust use `libunwind` directly, or maybe use a custom target definition if necessary. At most maybe the Rust standard library needs patching for incorrect assumptions about the unwinder library? However, I do think that this PR is an improvement over the status quo apart from the inaccurate comment, since the symlink is a terrible hack that we shouldn’t need.

I think that the more general solution is probably going to be packaging [`llvm-libgcc`](https://github.com/llvm/llvm-project/blob/e9a20f77ee2117b4a6eb40826b7280e29ad29e1e/llvm-libgcc/docs/LLVMLibgcc.rst), though that shouldn’t be necessary for Rust. As the linked documentation says, `glibc` makes assumptions about `libgcc`, so replacing `libgcc` with `compiler-rt` + `libunwind` while using `glibc` works best with a `libgcc` shim. (But it’s possible this is out of date or I’m misunderstanding things.)

cc @RossComputerGuy
