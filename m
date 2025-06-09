From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Mon, 09 Jun 2025 00:24:27 +0000
Message-ID: <371556.c2954359243@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-2954359243
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to rebase this from head of master, update the package version, then tweak the nix a little:

- https://github.com/NixOS/nixpkgs/compare/master...ruffsl:pkg-wifiman-2
- fc1e26950e8ca56de2da3d02792ac9d457e41242

But no luck in resolving this runtime error, or missing file. Any ideas?
```shell
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ export RUST_BACKTRACE=full
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ nix run .#wifiman

** (wi-fiman-desktop:1716404): WARNING **: 19:15:40.910: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
thread 'main' panicked at src/main.rs:233:14:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
stack backtrace:
   0:     0x564bcb132f9a - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h5b6bd5631a6d1f6b
   1:     0x564bcb15d443 - core::fmt::write::h7550c97b06c86515
   2:     0x564bcb12eae3 - std::io::Write::write_fmt::h7b09c64fe0be9c84
   3:     0x564bcb132de2 - std::sys::backtrace::BacktraceLock::print::h2395ccd2c84ba3aa
   4:     0x564bcb13406c - std::panicking::default_hook::{{closure}}::he19d4c7230e07961
   5:     0x564bcb133eb2 - std::panicking::default_hook::hf614597d3c67bbdb
   6:     0x564bcb134647 - std::panicking::rust_panic_with_hook::h8942133a8b252070
   7:     0x564bcb1344da - std::panicking::begin_panic_handler::{{closure}}::hb5f5963570096b29
   8:     0x564bcb133479 - std::sys::backtrace::__rust_end_short_backtrace::h6208cedc1922feda
   9:     0x564bcb13416c - rust_begin_unwind
  10:     0x564bcab7c3d0 - core::panicking::panic_fmt::h0c3082644d1bf418
  11:     0x564bcab7c816 - core::result::unwrap_failed::hd20b4aa073bda1e2
  12:     0x564bcac25b0f - core::ops::function::FnOnce::call_once{{vtable.shim}}::h03883d7941d01358
  13:     0x564bcac3c9ae - tauri::app::Builder<R>::build::h028341ee01b24a9f
  14:     0x564bcac9301a - wifiman_desktop_tauri::main::hb5125e050b4c48a6
  15:     0x564bcabe8b03 - std::sys::backtrace::__rust_begin_short_backtrace::h5d5c9afc0f121ef7
  16:     0x564bcac43ab9 - std::rt::lang_start::{{closure}}::he016567ef74d68f9
  17:     0x564bcb12732e - std::rt::lang_start_internal::h1c66660c99c8424c
  18:     0x564bcac967c5 - main
  19:     0x7fa5a5c2a47e - __libc_start_call_main
  20:     0x7fa5a5c2a539 - __libc_start_main_impl
  21:     0x564bcab7cd85 - _start
  22:                0x0 - <unknown>
```
