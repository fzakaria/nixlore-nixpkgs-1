From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: satty segfaults after updating nixpkgs
Date: Thu, 07 Nov 2024 18:05:05 +0000
Message-ID: <354080.c2462904483@nixpkgs.nixlore.dev>
In-Reply-To: <354080@nixpkgs.nixlore.dev>
References: <354080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354080#issuecomment-2462904483
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: works after disabling amdvlk

For future reference, stack trace from core dump

Stack trace
```
Stack trace of thread 7388:
#0  0x00007fc4dbff902d wl_proxy_add_listener (libwayland-client.so.0 + 0x702d)
#1  0x00007fc476d986dc n/a (amdvlk64.so + 0x5986dc)
#2  0x00007fc476d98953 n/a (amdvlk64.so + 0x598953)
#3  0x00007fc476c86fd1 n/a (amdvlk64.so + 0x486fd1)
#4  0x00007fc476eed35f n/a (amdvlk64.so + 0x6ed35f)
#5  0x00007fc4dd71047b gdk_vulkan_context_check_swapchain (libgtk-4.so.1 + 0x51047b)
#6  0x00007fc4dd7117d7 gdk_vulkan_context_real_init (libgtk-4.so.1 + 0x5117d7)
#7  0x00007fc4dce891ff g_initable_new_valist (libgio-2.0.so.0 + 0x891ff)
#8  0x00007fc4dce892e9 g_initable_new (libgio-2.0.so.0 + 0x892e9)
#9  0x00007fc4dd74dab8 gsk_vulkan_renderer_create_context (libgtk-4.so.1 + 0x54dab8)
#10 0x00007fc4dd7a05f4 gsk_gpu_renderer_realize (libgtk-4.so.1 + 0x5a05f4)
#11 0x00007fc4dd722618 gsk_renderer_do_realize (libgtk-4.so.1 + 0x522618)
#12 0x00007fc4dd7237e9 gsk_renderer_new_for_surface (libgtk-4.so.1 + 0x5237e9)
#13 0x00007fc4dd4dfb30 gtk_window_realize (libgtk-4.so.1 + 0x2dfb30)
#14 0x00007fc4dd1b3fb1 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x17fb1)
#15 0x00007fc4dd1c9b6c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2db6c)
#16 0x00007fc4dd1cf542 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33542)
#17 0x00007fc4dd1cf5ff g_signal_emit (libgobject-2.0.so.0 + 0x335ff)
#18 0x00007fc4dd4d381f gtk_widget_realize (libgtk-4.so.1 + 0x2d381f)
#19 0x00007fc4dd4e5ccd gtk_window_show (libgtk-4.so.1 + 0x2e5ccd)
#20 0x00007fc4dd1b3da8 g_closure_invoke (libgobject-2.0.so.0 + 0x17da8)
#21 0x00007fc4dd1c8238 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c238)
#22 0x00007fc4dd1c9a71 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2da71)
#23 0x00007fc4dd1cf542 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33542)
#24 0x00007fc4dd1cf5ff g_signal_emit (libgobject-2.0.so.0 + 0x335ff)
#25 0x00007fc4dd4c8db9 gtk_widget_show (libgtk-4.so.1 + 0x2c8db9)
#26 0x00005594abfbd690 _ZN3gio4auto11application14ApplicationExt16connect_activate19activate_trampoline17h16f4016c750c0bb6E (.satty-wrapped + 0>
#27 0x00007fc4dd1b3da8 g_closure_invoke (libgobject-2.0.so.0 + 0x17da8)
#28 0x00007fc4dd1c80fc signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c0fc)
#29 0x00007fc4dd1c9a71 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2da71)
#30 0x00007fc4dd1cf542 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33542)
#31 0x00007fc4dd1cf5ff g_signal_emit (libgobject-2.0.so.0 + 0x335ff)
#32 0x00007fc4dcef2920 g_application_real_local_command_line (libgio-2.0.so.0 + 0xf2920)
#33 0x00007fc4dcef2ab6 g_application_run (libgio-2.0.so.0 + 0xf2ab6)
#34 0x00005594ac02a4b7 _ZN3gio11application20ApplicationExtManual13run_with_args17h19c44a7c9bbef139E (.satty-wrapped + 0xda4b7)
#35 0x00005594abfd30d9 _ZN5relm43app16RelmApp$LT$M$GT$3run17h0993d0ad6acd6e19E (.satty-wrapped + 0x830d9)
#36 0x00005594abff81a0 _ZN5satty4main17hbfa09ae2a9c4e008E (.satty-wrapped + 0xa81a0)
#37 0x00005594ac034433 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hfb844460b1395e71E (.satty-wrapped + 0xe4433)
#38 0x00005594ac015d5d _ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4d482b5d2aebf5efE.llvm.10530956842523456472 (.satty-wrapped + 0xc>
#39 0x00005594ac1fc335 _ZN3std2rt19lang_start_internal17h2084fce485147f46E (.satty-wrapped + 0x2ac335)
#40 0x00005594abffcb85 main (.satty-wrapped + 0xacb85)
#41 0x00007fc4dcb4a27e __libc_start_call_main (libc.so.6 + 0x2a27e)
#42 0x00007fc4dcb4a339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
#43 0x00005594abf9a505 _start (.satty-wrapped + 0x4a505)
```
When running with `rust-gdb satty` and executing `run --filename - < test.png`, program receive SIGSEGV in `wl_proxy_add_listener`

Program no longer crashes after I disabled `hardware.amdgpu.amdvlk.enable`, so it's probably issue with wayland/amdvlk/gtk, though I don't know where to report that
