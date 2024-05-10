From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Fri, 10 May 2024 19:10:29 +0000
Message-ID: <308097.c2105136120@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2105136120
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the long run, building from source is definitely the best way and it's where I personally would like to go

Yeah definitely!

> I just copied the contents of the pr and added it into my flake's custom pkgs folder, will update when it finishes compiling

Also quick update, running a backtrace for the app results in the log below.. something to do with Wayland apparently? (which I do have installed, as I'm using Plasma 6 with my desktop which supports a Nvidia RTX 2060 using the propritery drivers)
```
❯ RUST_BACKTRACE=full alvr_dashboard
thread 'main' panicked at alvr/dashboard/src/main.rs:114:6:
called `Result::unwrap()` on an `Err` value: WinitEventLoop(Os(OsError { line: 80, file: "/build/cargo-vendor-dir/winit-0.29.15/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) }))
stack backtrace:
   0:     0x55e013e9fae7 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h83d3e31f1809523c
   1:     0x55e013ed9f90 - core::fmt::write::h76573a5842288faa
   2:     0x55e013ebb245 - std::io::Write::write_fmt::hb095d534967ab243
   3:     0x55e013e9f8b4 - std::sys_common::backtrace::print::h73765b495122298a
   4:     0x55e013ea0427 - std::panicking::default_hook::{{closure}}::hfad133b7877f7d1a
   5:     0x55e013ea0187 - std::panicking::default_hook::hb7ccbed45ddd154f
   6:     0x55e013ea0998 - std::panicking::rust_panic_with_hook::h03308f3977d70e82
   7:     0x55e013ea087a - std::panicking::begin_panic_handler::{{closure}}::h6543c8dd74f459e9
   8:     0x55e013e9fd16 - std::sys_common::backtrace::__rust_end_short_backtrace::h68617e661e847078
   9:     0x55e013ea05c4 - rust_begin_unwind
  10:     0x55e012e65d45 - core::panicking::panic_fmt::hf7f647d933c4266a
  11:     0x55e012e66273 - core::result::unwrap_failed::hea2b65c1fd5e91f1
  12:     0x55e0130bce2f - alvr_dashboard::main::h72be6c550f519456
  13:     0x55e01300a693 - std::sys_common::backtrace::__rust_begin_short_backtrace::h547364518e5dba4a
  14:     0x55e013085bc9 - std::rt::lang_start::{{closure}}::hdefceb12001d1d82
  15:     0x55e013ea04c4 - std::panicking::try::hbc3e77d512204ae2
  16:     0x55e013e8d22b - std::rt::lang_start_internal::hf04efd76000e5213
  17:     0x55e0130bd1dc - main
  18:     0x7f853e96410e - __libc_start_call_main
  19:     0x7f853e9641c9 - __libc_start_main@@GLIBC_2.34
  20:     0x55e012e66685 - _start
  21:                0x0 - <unknown>

```
