From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Tue, 31 Dec 2024 16:41:35 +0000
Message-ID: <338610.rc1900192311@nixpkgs.nixlore.dev>
In-Reply-To: <338610.rc1900190458@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.rc1900190458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1900192311
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "lovely-injector";
> +  inherit version;
> +  src = lovelyInjector;
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-Mkmj+ENdUge1V1cVAQOV2K01sYKEyhxTse0f5o6H6Xc=";
> +  # Disable tests, they are broken on my machine
> +  doCheck = false;

Fails on my machine too:
```
>      Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/lovely-06036e4c23170cc0)
       > INFO - [♥] Lovely 0.6.0
       > thread '<unnamed>' panicked at crates/lovely-core/src/lib.rs:79:47:
       > Failed to parse argument.: DoesNotRequireValue(Long("test-threads"))
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > thread '<unnamed>' panicked at core/src/panicking.rs:221:5:
       > panic in a function that cannot unwind
       > stack backtrace:
       >    0:     0x555555670fa9 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h2f5a6b58013db6e9
       >    1:     0x5555556946c3 - core::fmt::write::hfa96557f28429d69
       >    2:     0x555555659b23 - std::io::Write::write_fmt::h37f3912886494215
       >    3:     0x555555670df3 - std::sys::backtrace::BacktraceLock::print::h82a3e77ee14f93d1
       >    4:     0x555555662704 - std::panicking::default_hook::{{closure}}::h4089ac0fd21dfdaa
       >    5:     0x5555556624e8 - std::panicking::default_hook::hde6b2b92b4b8a422
       >    6:     0x555555662b74 - std::panicking::rust_panic_with_hook::h04d84002b0e420ae
       >    7:     0x555555671c56 - std::panicking::begin_panic_handler::{{closure}}::hf0b93ce775256187
       >    8:     0x5555556711d9 - std::sys::backtrace::__rust_end_short_backtrace::h13db8456c52fd998
       >    9:     0x55555566279c - rust_begin_unwind
       >   10:     0x5555555721cd - core::panicking::panic_nounwind_fmt::hb0e640aeb48a1ef8
       >   11:     0x555555572262 - core::panicking::panic_nounwind::h748de3548a6142ec
       >   12:     0x555555572325 - core::panicking::panic_cannot_unwind::h63fdedee79346b5b
       >   13:     0x555555572aa3 - lovely::construct___rust_ctor___ctor::construct___rust_ctor___ctor::h45dfcb60ae8aa5be
       >   14:     0x7ffff7c2a32e - __libc_start_main_alias_2
       >   15:     0x555555572ad5 - _start
       >   16:                0x0 - <unknown>
       > thread caused non-unwinding panic. aborting.
       > error: test failed, to rerun pass `-p lovely-unix --lib`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/lovely-06036e4c23170cc0 --test-threads=16` (signal: 6, SIGABRT: process abort signal)
       For full logs, run 'nix log /nix/store/cncpsc72daxk8gvvp2sa56xga37ng1vb-lovely-injector-0.6.0.drv'.


```
