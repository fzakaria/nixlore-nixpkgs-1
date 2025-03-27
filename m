From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Thu, 27 Mar 2025 13:26:16 +0000
Message-ID: <393213.c2758037746@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2758037746
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin-to-Darwin cross works at the moment, right? Does it still work after this change? Including gccStdenv?

I have no reason to expect it’d break, but I’ll spin up a build.

> @Ericson2314 WDYT? IIRC we previously had the principle that config triples should always be GNU ones.

FWIW, this is still a “GNU triple” insofar as Autotools, GCC, etc. will happily accept `arm64-*` and treat it as `aarch64-*`. Autotools normalizes it, but `gcc -dumpmachine` will even print back `arm64-apple-darwin` if configured this way.

If we always want to use the canonical triples that GNU tooling uses to understand the platform, then we’ll have to drop this TODO, as although GNU tooling makes a perfunctory effort to acknowledge that `macos`/`macosx` is an OS, all the platform checks in Autotools, GCC, etc. reliably only condition on `darwin`:

https://github.com/NixOS/nixpkgs/blob/35a5901188d7d15cd2ebbb86916551a8ee97a7b6/lib/systems/parse.nix#L325-L327

(And it should be renamed to the canonical `macosx`, too.)

I do think it sucks for the canonical form of the architecture part of the triple to depend on the OS. I suspect there is probably already precedent for old, weird platforms, especially when you get into architecture variants? But I’m not sure.

In general though it seems hopeless to have one canonical idea of a triple that we use for all compiler tooling; canonical LLVM and GCC triples are just not always reliably the same. Even Clang and LLVM have subtly different triple handling. We should probably have `gnu.target`, `llvm.target`, and so on, but that’s pretty out of scope. The native Darwin toolchain uses `arm64-apple-darwin`, so that’s what most of the world expects to see (cf. GHC happily passing it to Clang despite not being configured with it), and even things which diverge for consistency (e.g. Rust) know that they have to translate it to/from `arm64` when dealing with the rest of the toolchain.

We could always make `arm64` canonical across all OSes…

> We have answers: turns out the fix was broken in the first place and you're going to accidentally fix it. Thank you!!!

Wonderful! Although I should disclaim that we’re considering encoding the Darwin kernel version of our minimum supported version in the triple too, as there’s a fair amount of tooling – e.g. GCC – that expects it, and I suppose that would bring the warning right back?

In an ideal world I guess we’d be able to determine whether a triple is “close enough” rather than an exact textual match. But right now I’m wondering where in GHC it determines what to pass for `-target`. I can try to take a look some other time, but if you have any GHC experts that would have a quicker time finding the logic and where we might be able to adjust its idea of the target…
