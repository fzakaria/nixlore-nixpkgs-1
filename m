From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger-fmt: init at 0.2.8
Date: Sat, 24 May 2025 07:19:13 +0000
Message-ID: <410425.c2906537897@nixpkgs.nixlore.dev>
In-Reply-To: <410425@nixpkgs.nixlore.dev>
References: <410425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410425#issuecomment-2906537897
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an issue during build.
```

thread '<unnamed>' panicked at src/cli/tests.rs:15:9:
CLI not built. Run `cargo build` to build the hledger-fmt debug executable!

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread '<unnamed>' panicked at library/core/src/panicking.rs:218:5:
panic in a function that cannot unwind
stack backtrace:
   0:     0x5555555d0cce - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9edbd6e38a8b0805
   1:     0x555555585143 - core::fmt::write::h7b1248e5e0c79c78
   2:     0x55555559f312 - std::io::Write::write_fmt::h5e301665499081bf
   3:     0x5555555ce2ae - std::panicking::default_hook::{{closure}}::h61b7aa0fc15f236b
   4:     0x5555555ce0b7 - std::panicking::default_hook::h2d21379b0b23a14f
   5:     0x5555555cead8 - std::panicking::rust_panic_with_hook::h100726ba9570b85a
   6:     0x5555555d13e5 - std::panicking::begin_panic_handler::{{closure}}::h141712493bfacf0c
   7:     0x5555555d1379 - std::sys::backtrace::__rust_end_short_backtrace::h891003731531c924
   8:     0x5555555ce61c - rust_begin_unwind
   9:     0x5555555674ec - core::panicking::panic_nounwind_fmt::ha2f9a57c040716ff
  10:     0x555555567555 - core::panicking::panic_nounwind::h9817f69376d9bbc4
  11:     0x555555567503 - core::panicking::panic_cannot_unwind::h0197944997fd9fc5
  12:     0x55555556b57d - hledger_fmt::cli::tests::check_cli_is_built::f::f::h39b06792cc6286d2
  13:     0x7ffff7c2a5ae - __libc_start_main_impl
  14:     0x55555556b5a5 - _start
  15:                0x0 - <unknown>
thread caused non-unwinding panic. aborting.
error: test failed, to rerun pass `--lib`

Caused by:
  process didn't exit successfully: `/build/hledger-fmt-0.2.8.tar.gz/target/x86_64-unknown-linux-gnu/release/deps/hledger_fmt-c566b1bc142941b6` (signal: 6, SIGABRT: process abort signal)
error: builder for '/nix/store/q4djf0crybpy9fpzd3ni7vcd3447nb9z-hledger-fmt-0.2.8.drv' failed with exit code 101;
       last 25 log lines:
       >
       > thread '<unnamed>' panicked at library/core/src/panicking.rs:218:5:
       > panic in a function that cannot unwind
       > stack backtrace:
       >    0:     0x5555555d0cce - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9edbd6e38a8b0805
       >    1:     0x555555585143 - core::fmt::write::h7b1248e5e0c79c78
       >    2:     0x55555559f312 - std::io::Write::write_fmt::h5e301665499081bf
       >    3:     0x5555555ce2ae - std::panicking::default_hook::{{closure}}::h61b7aa0fc15f236b
       >    4:     0x5555555ce0b7 - std::panicking::default_hook::h2d21379b0b23a14f
       >    5:     0x5555555cead8 - std::panicking::rust_panic_with_hook::h100726ba9570b85a
       >    6:     0x5555555d13e5 - std::panicking::begin_panic_handler::{{closure}}::h141712493bfacf0c
       >    7:     0x5555555d1379 - std::sys::backtrace::__rust_end_short_backtrace::h891003731531c924
       >    8:     0x5555555ce61c - rust_begin_unwind
       >    9:     0x5555555674ec - core::panicking::panic_nounwind_fmt::ha2f9a57c040716ff
       >   10:     0x555555567555 - core::panicking::panic_nounwind::h9817f69376d9bbc4
       >   11:     0x555555567503 - core::panicking::panic_cannot_unwind::h0197944997fd9fc5
       >   12:     0x55555556b57d - hledger_fmt::cli::tests::check_cli_is_built::f::f::h39b06792cc6286d2
       >   13:     0x7ffff7c2a5ae - __libc_start_main_impl
       >   14:     0x55555556b5a5 - _start
       >   15:                0x0 - <unknown>
       > thread caused non-unwinding panic. aborting.
       > error: test failed, to rerun pass `--lib`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/hledger-fmt-0.2.8.tar.gz/target/x86_64-unknown-linux-gnu/release/deps/hledger_fmt-c566b1bc142941b6` (signal: 6, SIGABRT: process abort signal)
       For full logs, run:
         nix log /nix/store/q4djf0crybpy9fpzd3ni7vcd3447nb9z-hledger-fmt-0.2.8.drv
```
