From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glamoroustoolkit: 1.0.11 -> 1.0.42
Date: Wed, 04 Sep 2024 18:11:15 +0000
Message-ID: <339546.c2329690791@nixpkgs.nixlore.dev>
In-Reply-To: <339546@nixpkgs.nixlore.dev>
References: <339546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339546#issuecomment-2329690791
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine but fails to run for me:
```
[nix-shell:~/.cache/nixpkgs-review/pr-339546-1]$ env RUST_BACKTRACE=full ./results/glamoroustoolkit/bin/GlamorousToolkit
thread 'main' panicked at vm-client-desktop/src/application.rs:108:9:
cannot find any dialog implementation (kdialog/zenity)
stack backtrace:
   0:     0x55c63e4caf15 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h1e1a1972118942ad
   1:     0x55c63e4f217b - core::fmt::write::hc090a2ffd6b28c4a
   2:     0x55c63e4c86df - std::io::Write::write_fmt::h8898bac6ff039a23
   3:     0x55c63e4cacee - std::sys_common::backtrace::print::ha96650907276675e
   4:     0x55c63e4cbfa9 - std::panicking::default_hook::{{closure}}::h215c2a0a8346e0e0
   5:     0x55c63e4cbced - std::panicking::default_hook::h207342be97478370
   6:     0x55c63e4cc443 - std::panicking::rust_panic_with_hook::hac8bdceee1e4fe2c
   7:     0x55c63e4cc324 - std::panicking::begin_panic_handler::{{closure}}::h00d785e82757ce3c
   8:     0x55c63e4cb3d9 - std::sys_common::backtrace::__rust_end_short_backtrace::h1628d957bcd06996
   9:     0x55c63e4cc057 - rust_begin_unwind
  10:     0x55c63e318643 - core::panicking::panic_fmt::hdc63834ffaaefae5
  11:     0x55c63e3234f8 - core::panicking::panic_display::h2c7d89f3c8cc83dd
  12:     0x55c63e30e226 - vm_client::application::pick_image_with_dialog::{{closure}}::panic_cold_display::ha9b89bc18959b9db
  13:     0x55c63e323aee - vm_client::application::Application::new::hfd6933855000e198
  14:     0x55c63e322c05 - vm_client::main::h519a8719885c9268
  15:     0x55c63e328b53 - std::sys_common::backtrace::__rust_begin_short_backtrace::hc9db2cb38e9613b5
  16:     0x55c63e323cc9 - std::rt::lang_start::{{closure}}::h9d13807ca0fd8dcb
  17:     0x55c63e4c1620 - std::rt::lang_start_internal::h3ed4fe7b2f419135
  18:     0x55c63e3233b5 - main
  19:     0x7f75231e114e - __libc_start_call_main
  20:     0x7f75231e1209 - __libc_start_main@@GLIBC_2.34
  21:     0x55c63e318cfe - _start
  22:                0x0 - <unknown>

```
