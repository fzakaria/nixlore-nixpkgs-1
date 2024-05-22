From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Wed, 22 May 2024 17:47:02 +0000
Message-ID: <308097.c2125414874@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2125414874
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the Wayland error, but still not running need to look into it:
```
[19:44:33.373619016 ERROR eframe::native::run] Exiting because of error: Found no glutin configs matching the template: ConfigTemplate { color_buffer_type: Rgb { r_size: 8, g_size: 8, b_size: 8 }, alpha_size: 8, depth_size: 0, stencil_size: 0, num_samples: None, min_swap_interval: None, max_swap_interval: None, config_surface_types: ConfigSurfaceTypes(WINDOW), api: None, transparency: false, single_buffering: false, stereoscopy: None, float_pixels: false, max_pbuffer_width: None, hardware_accelerated: None, max_pbuffer_height: None, native_window: None }. Error: Error { raw_code: None, raw_os_message: None, kind: NotFound } during event Resumed
thread 'main' panicked at alvr/dashboard/src/main.rs:114:6:
called `Result::unwrap()` on an `Err` value: NoGlutinConfigs(ConfigTemplate { color_buffer_type: Rgb { r_size: 8, g_size: 8, b_size: 8 }, alpha_size: 8, depth_size: 0, stencil_size: 0, num_samples: None, min_swap_interval: None, max_swap_interval: None, config_surface_types: ConfigSurfaceTypes(WINDOW), api: None, transparency: false, single_buffering: false, stereoscopy: None, float_pixels: false, max_pbuffer_width: None, hardware_accelerated: None, max_pbuffer_height: None, native_window: None }, Error { raw_code: None, raw_os_message: None, kind: NotFound })
stack backtrace:
   0:     0x55a2fbef4b37 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::h83d3e31f1809523c
   1:     0x55a2fbf2efe0 - core::fmt::write::h76573a5842288faa
   2:     0x55a2fbf10295 - std::io::Write::write_fmt::hb095d534967ab243
   3:     0x55a2fbef4904 - std::sys_common::backtrace::print::h73765b495122298a
   4:     0x55a2fbef5477 - std::panicking::default_hook::{{closure}}::hfad133b7877f7d1a
   5:     0x55a2fbef51d7 - std::panicking::default_hook::hb7ccbed45ddd154f
   6:     0x55a2fbef59e8 - std::panicking::rust_panic_with_hook::h03308f3977d70e82
   7:     0x55a2fbef58ca - std::panicking::begin_panic_handler::{{closure}}::h6543c8dd74f459e9
   8:     0x55a2fbef4d66 - std::sys_common::backtrace::__rust_end_short_backtrace::h68617e661e847078
   9:     0x55a2fbef5614 - rust_begin_unwind
  10:     0x55a2faebad45 - core::panicking::panic_fmt::hf7f647d933c4266a
  11:     0x55a2faebb273 - core::result::unwrap_failed::hea2b65c1fd5e91f1
  12:     0x55a2fb111e1f - alvr_dashboard::main::hfca61549dae5a1e2
  13:     0x55a2fb05fc03 - std::sys_common::backtrace::__rust_begin_short_backtrace::h8bc8c32c609a56b2
  14:     0x55a2fb0dabc9 - std::rt::lang_start::{{closure}}::h1fdf975ca851bdda
  15:     0x55a2fbef5514 - std::panicking::try::hbc3e77d512204ae2
  16:     0x55a2fbee227b - std::rt::lang_start_internal::hf04efd76000e5213
  17:     0x55a2fb1121cc - main
  18:     0x7f49f3be410e - __libc_start_call_main
  19:     0x7f49f3be41c9 - __libc_start_main@@GLIBC_2.34
  20:     0x55a2faebb685 - _start
  21:                0x0 - <unknown>
```
