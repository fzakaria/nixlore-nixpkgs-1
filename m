From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 9 -> 10
Date: Thu, 30 Jan 2025 22:55:24 +0000
Message-ID: <378066.c2625784267@nixpkgs.nixlore.dev>
In-Reply-To: <378066@nixpkgs.nixlore.dev>
References: <378066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378066#issuecomment-2625784267
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a crash with this:
```
thread 'main' panicked at src/components/media/video_player_renderer.rs:41:22:
gst-plugin-gtk4 should be available: BoolError { message: "Failed to find element factory with name 'gtk4paintablesink' for creating element", filename: "/build/cargo-deps-vendor/gstreamer-0.23.4/src/element_factory.rs", function: "gstreamer::element_factory::ElementBuilder::build::{{closure}}", line: 286 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread 'main' panicked at core/src/panicking.rs:221:5:
panic in a function that cannot unwind
stack backtrace:
   0:     0xaaab2827f6e0 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hae4c0e86ba23bd5e
   1:     0xaaab25d382f0 - core::fmt::write::h5f1ef58824cc8c00
   2:     0xaaab2827119c - std::io::Write::write_fmt::h86d21ae25ae409c9
   3:     0xaaab2827f5a0 - std::sys::backtrace::BacktraceLock::print::h2326df0a0f657c36
   4:     0xaaab282920a8 - std::panicking::default_hook::{{closure}}::h666aa795ece5d08c
   5:     0xaaab28291f54 - std::panicking::default_hook::h6ffc8639c9884bb7
   6:     0xaaab282925ac - std::panicking::rust_panic_with_hook::heb8423c888b231e7
   7:     0xaaab2828005c - std::panicking::begin_panic_handler::{{closure}}::heedd40ce73205b08
   8:     0xaaab2827f92c - std::sys::backtrace::__rust_end_short_backtrace::hb3c38eccf24fa989
   9:     0xaaab282921b8 - rust_begin_unwind
  10:     0xaaab25c56e1c - core::panicking::panic_nounwind_fmt::h24d5a6b7667ff846
  11:     0xaaab25c56e94 - core::panicking::panic_nounwind::h6f6ac8babd5891c5
  12:     0xaaab25c56f80 - core::panicking::panic_cannot_unwind::hbe4d5bfd827bc71e
  13:     0xaaab26111b48 - gstreamer_play::subclass::play_video_renderer::video_renderer_create_video_sink::h1d8072da7e2bad70
  14:     0xffffb4b892e8 - gst_play_set_playbin_video_sink
  15:     0xffffb4b8bc44 - gst_play_set_property
  16:     0xffffb5e7ee4c - object_set_property
  17:     0xffffb5e83d68 - g_object_setv
  18:     0xffffb5064a74 - _gtk_builder_construct
  19:     0xffffb5066de0 - builder_construct
  20:     0xffffb5069514 - end_element
  21:     0xffffb5067048 - proxy_end_element
  22:     0xffffb5267ec4 - _gtk_buildable_parser_replay_precompiled
  23:     0xffffb5069dd8 - _gtk_builder_parser_parse_buffer
  24:     0xffffb5061eb4 - gtk_builder_extend_with_template
  25:     0xffffb5237710 - gtk_widget_init_template
  26:     0xaaab2668e2b8 - glib::subclass::types::instance_init::hb2ea684fcd885376
  27:     0xffffb5e9fcac - g_type_create_instance
  28:     0xffffb5e80a98 - g_object_new_internal.part.0
  29:     0xffffb5e82e20 - g_object_new_with_properties
  30:     0xaaab26f2f3e0 - glib::object::Object::new_internal::h4270a8462814884d
  31:     0xaaab265ad57c - glib::main_context_futures::<impl glib::auto::main_context::MainContext>::spawn_local_with_priority::{{closure}}::h5b651b7120270f4a
  32:     0xaaab26f32490 - glib::main_context_futures::TaskSource::dispatch::h4d347d5f6ffee9ec
  33:     0xffffb5d350f4 - g_main_context_dispatch_unlocked
  34:     0xffffb5d377e8 - g_main_context_iterate_unlocked.isra.0
  35:     0xffffb5d3821c - g_main_context_iteration
  36:     0xffffb4cdf0e8 - g_application_run
  37:     0xaaab26e2ada4 - fractal::main::h07b5789edcef2ea8
  38:     0xaaab262ce518 - std::sys::backtrace::__rust_begin_short_backtrace::hda80203cf1783042
  39:     0xaaab262ce3c4 - std::rt::lang_start::{{closure}}::h812c98837b496cec
  40:     0xaaab2829016c - std::rt::lang_start_internal::hbd784954ea8b7612
  41:     0xaaab26f27100 - main
  42:     0xffffb3cb62b4 - __libc_start_call_main
  43:     0xffffb3cb6398 - __libc_start_main@@GLIBC_2.34
  44:     0xaaab25ccd170 - _start
  45:                0x0 - <unknown>
thread caused non-unwinding panic. aborting.
Aborted (core dumped)
```
while scrolling through a chat history
