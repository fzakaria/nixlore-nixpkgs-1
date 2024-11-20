From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: init at 0.1.3
Date: Wed, 20 Nov 2024 11:08:22 +0000
Message-ID: <357156.r2448307028@nixpkgs.nixlore.dev>
In-Reply-To: <357156@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156#pullrequestreview-2448307028
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux. Builds and runs fine.
HOWEVER: This instantly crashes when started from tty, which i expected to work on a tui app.
```
fetching git input 'git+file:///home/grimmauld/coding/nixpkgs'
[?1049h[?1000h[?1002h[?1003h[?1015h[?1006h[2J[?1049lthread 'main' panicked at src/components/password_store.rs:76:41:
called `Result::unwrap()` on an `Err` value: Unknown { .. } - "Unknown error while interacting with the clipboard: X11 server connection timed out because it was unreachable"
stack backtrace:
   0:     0x55aafecd2dad - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9754a6437f1de22a
   1:     0x55aafec5460b - core::fmt::write::hb706a393bb60a06f
   2:     0x55aafecdafcf - std::io::Write::write_fmt::h9b447dc5d824d0bd
   3:     0x55aafed077e5 - std::panicking::default_hook::{{closure}}::h227952daede9dd84
   4:     0x55aafed07407 - std::panicking::default_hook::h31626ee1feb8ee2a
   5:     0x55aafed07f38 - std::panicking::rust_panic_with_hook::h76d2aa694a00748e
   6:     0x55aafecd33a7 - std::panicking::begin_panic_handler::{{closure}}::h8855a344ffa1638b
   7:     0x55aafecd2fc9 - std::sys::backtrace::__rust_end_short_backtrace::h3110d0cbfbf26886
   8:     0x55aafed079a4 - rust_begin_unwind
   9:     0x55aafec27f33 - core::panicking::panic_fmt::h3af706d0346c1c60
  10:     0x55aafec27aa6 - core::result::unwrap_failed::h2ba69a02b8a8418b
  11:     0x55aafec7b6a4 - passepartui::components::password_store::PasswordStore::new::h86e3c8e578b0c68d
  12:     0x55aafec97ef0 - passepartui::main::h30da54bf67128974
  13:     0x55aafec92ec3 - std::sys::backtrace::__rust_begin_short_backtrace::h25b594d9507393f9
  14:     0x55aafec8b99c - std::rt::lang_start::{{closure}}::h6d1cb3f06454384e
  15:     0x55aafed0abb3 - std::rt::lang_start_internal::h2084fce485147f46
  16:     0x55aafec9886c - main
  17:     0x7ff6906e727e - __libc_start_call_main
  18:     0x7ff6906e7339 - __libc_start_main_alias_2
  19:     0x55aafec350e5 - _start
  20:                0x0 - <unknown>
```
This might however be an upstream issue expecting some x11 clipboard that just isn't available in tty. I did not dig too deep.
