From: "th7nder" <th7nder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Tue, 04 Feb 2025 12:32:38 +0000
Message-ID: <323869.c2633773890@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2633773890
X-GitHub-Login: th7nder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've encountered issue with this solution as well.
It fails for us in an unusual place, e.g. rust library tries to detect whether a given toolchain supports a flag `-std=c++17`.
https://github.com/brson/wasm-opt-rs/blob/8854bd8a58d7393c7bacd950884aea521ce8e19f/components/wasm-opt-sys/build.rs#L365

Code responsible for that is in the rust ecosystem crate:
https://github.com/rust-lang/cc-rs/blob/c82ea31f88ad999e3b2a287ac7c1039f53e975e1/src/lib.rs#L1365
It basically compiles a file and checks whether exit code was 0 and nothing was on the stderr.
It sets the `-target` by default.

However something was in on the stderr:
```
stderr: "Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.\n"
```

I think this warning gives an unintended side effect which doesn't make sense in this case.

@emilazy what do you think?
