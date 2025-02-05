From: "th7nder" <th7nder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Wed, 05 Feb 2025 00:27:17 +0000
Message-ID: <323869.c2635436334@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2635436334
X-GitHub-Login: th7nder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--target` is set almost always.
1. `is_flag_supported` calls `is_flag_supported_inner` with `self.get_target()` https://github.com/rust-lang/cc-rs/blob/c82ea31f88ad999e3b2a287ac7c1039f53e975e1/src/lib.rs#L1249
2. `self.get_target()` sets the target always, either from env variable or from cache: https://github.com/rust-lang/cc-rs/blob/c82ea31f88ad999e3b2a287ac7c1039f53e975e1/src/lib.rs#L3512.
3. `try_get_compiler()` gets it: https://github.com/rust-lang/cc-rs/blob/c82ea31f88ad999e3b2a287ac7c1039f53e975e1/src/lib.rs#L1913
4. It adds default flags, based on the environment variables by default:
https://github.com/rust-lang/cc-rs/blob/c82ea31f88ad999e3b2a287ac7c1039f53e975e1/src/lib.rs#L1921

It's set both on Linux and MacOS by default.
We can disable setting those flags by setting `CRATE_CC_NO_DEFAULTS=1`.
I set it, tested it and it now compiles, however - I'm not sure whether there are any huge implications of using this flag.

I get that the `cross-compiling` using a wrapped compiler for another platform is not a good idea. However the case here is that they `cross-compile` for the same platform as compiler, for some reason.
This issue will affects all of the crates in the Rust ecosystem which are using `cc-rs` and detecting some flags. 
I guess that's a lot.

Maybe we should add this warning only if `TARGET != HOST_PLATFORM`? Would that be possible?
