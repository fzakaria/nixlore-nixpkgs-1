From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crashes when maximizing
Date: Thu, 29 May 2025 10:30:40 +0000
Message-ID: <411554.c2918985055@nixpkgs.nixlore.dev>
In-Reply-To: <411554@nixpkgs.nixlore.dev>
References: <411554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411554#issuecomment-2918985055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. With your script, I was able to reproduce in a VM with X11 session. Looks like it is a crash in mesa, possibly https://gitlab.freedesktop.org/mesa/mesa/-/issues/11841:
```
(gdb) bt
#0  0x00007f148a337489 in util_fill_rect () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#1  0x00007f148a337775 in util_fill_box () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#2  0x00007f148a491e78 in lp_rast_clear_color () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#3  0x00007f148a492925 in rasterize_scene () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#4  0x00007f148a492eb9 in lp_rast_queue_scene () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#5  0x00007f148a4a18cb in set_scene_state.isra () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#6  0x00007f148a4902d8 in llvmpipe_flush () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#7  0x00007f148a49035a in llvmpipe_finish () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#8  0x00007f148a49045f in llvmpipe_flush_resource () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#9  0x00007f148a48e304 in llvmpipe_transfer_map_ms () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#10 0x00007f148a48e671 in llvmpipe_transfer_map () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#11 0x00007f148a337677 in util_clear_color_texture () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#12 0x00007f148a337d35 in util_clear_render_target () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#13 0x00007f148a28ab2a in clear_attachment_layers () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#14 0x00007f148a28ac2c in handle_clear_attachments () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#15 0x00007f148a29050d in lvp_execute_cmd_buffer () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#16 0x00007f148a2916fc in lvp_execute_cmds () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#17 0x00007f148a27e46b in lvp_queue_submit () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#18 0x00007f148a223436 in vk_queue_submit_final () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#19 0x00007f148a2236f4 in vk_queue_submit_thread_func () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#20 0x00007f148a32b627 in impl_thrd_routine () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#21 0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#22 0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78
(gdb) thread apply all bt

Thread 12 (Thread 0x7f14ba6c66c0 (LWP 3386)):
#0  0x00007f14c241a38e in __futex_abstimed_wait_common64 (private=0, futex_word=0xf4a8868, expected=0, op=393, abstime=0x0, cancel=true) at futex-internal.c:57
#1  __futex_abstimed_wait_common (futex_word=futex_word@entry=0xf4a8868, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0, cancel=cancel@entry=true) at futex-internal.c:87
#2  0x00007f14c241a42f in __GI___futex_abstimed_wait_cancelable64 (futex_word=futex_word@entry=0xf4a8868, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0) at futex-internal.c:139
#3  0x00007f14c241d010 in __pthread_cond_wait_common (cond=0xf4a8840, mutex=0xf4a8810, clockid=0, abstime=0x0) at pthread_cond_wait.c:503
#4  ___pthread_cond_wait (cond=0xf4a8840, mutex=0xf4a8810) at pthread_cond_wait.c:618
#5  0x00007f14a976bdf9 in cnd_wait (cond=<optimized out>, mtx=<optimized out>) at ../src/c11/impl/threads_posix.c:111
#6  0x00007f14a9734cab in util_queue_thread_func (input=input@entry=0xf46da90) at ../src/util/u_queue.c:275
#7  0x00007f14a976bd27 in impl_thrd_routine (p=<optimized out>) at ../src/c11/impl/threads_posix.c:43
#8  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#9  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 11 (Thread 0x7f14889046c0 (LWP 3404)):
#0  0x00007f14c241a38e in __futex_abstimed_wait_common64 (private=0, futex_word=0x11242db8, expected=0, op=393, abstime=0x0, cancel=true) at futex-internal.c:57
#1  __futex_abstimed_wait_common (futex_word=futex_word@entry=0x11242db8, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0, cancel=cancel@entry=true) at futex-internal.c:87
#2  0x00007f14c241a42f in __GI___futex_abstimed_wait_cancelable64 (futex_word=futex_word@entry=0x11242db8, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0) at futex-internal.c:139
#3  0x00007f14c241d010 in __pthread_cond_wait_common (cond=0x11242d90, mutex=0x11242d60, clockid=0, abstime=0x0) at pthread_cond_wait.c:503
#4  ___pthread_cond_wait (cond=0x11242d90, mutex=0x11242d60) at pthread_cond_wait.c:618
#5  0x00007f148a32b6f9 in cnd_wait () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#6  0x00007f148a2f866b in util_queue_thread_func () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#7  0x00007f148a32b627 in impl_thrd_routine () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#8  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#9  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 10 (Thread 0x7f14bd5dbdc0 (LWP 3378)):
#0  0x00007f14c241a38e in __futex_abstimed_wait_common64 (private=0, futex_word=0x1406dd18, expected=0, op=393, abstime=0x0, cancel=true) at futex-internal.c:57
#1  __futex_abstimed_wait_common (futex_word=futex_word@entry=0x1406dd18, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0, cancel=cancel@entry=true) at futex-internal.c:87
#2  0x00007f14c241a42f in __GI___futex_abstimed_wait_cancelable64 (futex_word=futex_word@entry=0x1406dd18, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0) at futex-internal.c:139
#3  0x00007f14c241d010 in __pthread_cond_wait_common (cond=0x1406dcf0, mutex=0x1406dcc8, clockid=0, abstime=0x0) at pthread_cond_wait.c:503
#4  ___pthread_cond_wait (cond=0x1406dcf0, mutex=0x1406dcc8) at pthread_cond_wait.c:618
#5  0x00007f148a32b6f9 in cnd_wait () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#6  0x00007f148a295ee7 in lvp_pipe_sync_wait () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#7  0x00007f148a2193ca in vk_common_WaitForFences () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#8  0x00007f148a1ff511 in wsi_common_queue_present () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#9  0x00007f14c2edc6b4 in gdk_vulkan_context_end_frame (draw_context=<optimized out>, painted=<optimized out>) at ../gdk/gdkvulkancontext.c:812
#10 0x00007f14c2eaf4c8 in gdk_draw_context_end_frame_full (context=<optimized out>) at ../gdk/gdkdrawcontext.c:445
#11 0x00007f14c2f49705 in gsk_gpu_renderer_render (renderer=<optimized out>, root=0x147761d0, region=<optimized out>) at ../gsk/gpu/gskgpurenderer.c:452
#12 0x00007f14c2eef606 in gsk_renderer_render (renderer=renderer@entry=0x130a5580, root=root@entry=0x147761d0, region=region@entry=0x1313be90) at ../gsk/gskrenderer.c:473
#13 0x00007f14c2c8ec68 in gtk_widget_render (widget=widget@entry=0x111471c0, surface=0x11507900, region=region@entry=0x1313be90) at ../gtk/gtkwidget.c:12120
--Type <RET> for more, q to quit, c to continue without paging--c
#14 0x00007f14c2c96bb5 in surface_render (surface=<optimized out>, region=region@entry=0x1313be90, widget=widget@entry=0x111471c0) at ../gtk/gtkwindow.c:4830
#15 0x00007f14c2e35176 in _gdk_marshal_BOOLEAN__BOXEDv (closure=0x11522d10, return_value=0x7fffa0c2a6d0, instance=<optimized out>, args=<optimized out>, marshal_data=<optimized out>, n_params=<optimized out>, param_types=0xf49c800) at gdk/gdkmarshalers.c:130
#16 0x00007f14c36501f1 in _g_closure_invoke_va (closure=0x11522d10, return_value=0x7fffa0c2a6d0, instance=0x11507900, args=0x7fffa0c2a7d0, n_params=1, param_types=0xf49c800) at ../gobject/gclosure.c:896
#17 0x00007f14c3665811 in signal_emit_valist_unlocked (instance=instance@entry=0x11507900, signal_id=signal_id@entry=46, detail=detail@entry=0, var_args=var_args@entry=0x7fffa0c2a7d0) at ../gobject/gsignal.c:3438
#18 0x00007f14c366c122 in g_signal_emit_valist (instance=0x11507900, signal_id=46, detail=0, var_args=0x7fffa0c2a7d0) at ../gobject/gsignal.c:3277
#19 0x00007f14c366c1df in g_signal_emit (instance=instance@entry=0x11507900, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3597
#20 0x00007f14c2ed1f72 in gdk_surface_paint_on_clock (clock=<optimized out>, data=0x11507900) at ../gdk/gdksurface.c:1459
#21 gdk_surface_paint_on_clock (clock=<optimized out>, data=0x11507900) at ../gdk/gdksurface.c:1435
#22 0x00007f14c36501f1 in _g_closure_invoke_va (closure=0x11507fa0, return_value=0x0, instance=0x11507e80, args=0x7fffa0c2ab70, n_params=0, param_types=0x0) at ../gobject/gclosure.c:896
#23 0x00007f14c36665a1 in signal_emit_valist_unlocked (instance=instance@entry=0x11507e80, signal_id=signal_id@entry=55, detail=detail@entry=0, var_args=var_args@entry=0x7fffa0c2ab70) at ../gobject/gsignal.c:3438
#24 0x00007f14c366c122 in g_signal_emit_valist (instance=0x11507e80, signal_id=55, detail=0, var_args=0x7fffa0c2ab70) at ../gobject/gsignal.c:3277
#25 0x00007f14c366c1df in g_signal_emit (instance=instance@entry=0x11507e80, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3597
#26 0x00007f14c2eb84af in _gdk_frame_clock_emit_paint (frame_clock=frame_clock@entry=0x11507e80) at ../gdk/gdkframeclock.c:735
#27 0x00007f14c2eb93bd in gdk_frame_clock_paint_idle (data=data@entry=0x11507e80) at ../gdk/gdkframeclockidle.c:634
#28 0x00007f14c2eb961c in gdk_frame_clock_flush_idle (data=data@entry=0x11507e80) at ../gdk/gdkframeclockidle.c:400
#29 0x00007f14c353c9f4 in g_timeout_dispatch (source=0x114eb380, callback=0x7f14c2eb95b0 <gdk_frame_clock_flush_idle>, user_data=0x11507e80) at ../glib/gmain.c:5111
#30 0x00007f14c353981e in g_main_dispatch (context=0xf39fc10) at ../glib/gmain.c:3398
#31 g_main_context_dispatch_unlocked (context=context@entry=0xf39fc10) at ../glib/gmain.c:4249
#32 0x00007f14c353ba90 in g_main_context_iterate_unlocked (context=context@entry=0xf39fc10, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4314
#33 0x00007f14c353c2bc in g_main_context_iteration (context=context@entry=0xf39fc10, may_block=may_block@entry=1) at ../glib/gmain.c:4379
#34 0x00007f14c379233d in g_application_run (application=application@entry=0xf3989e0, argc=argc@entry=3, argv=argv@entry=0x7fffa0c2afc8) at ../gio/gapplication.c:2715
#35 0x000000000040e389 in main (argc=3, argv=0x7fffa0c2afc8) at ../src/main.c:52

Thread 9 (Thread 0x7f148bfff6c0 (LWP 3422)):
#0  0x00007f14c241a38e in __futex_abstimed_wait_common64 (private=0, futex_word=0x139d5488, expected=0, op=137, abstime=0x7f148bffe7e0, cancel=true) at futex-internal.c:57
#1  __futex_abstimed_wait_common (futex_word=futex_word@entry=0x139d5488, expected=expected@entry=0, clockid=clockid@entry=1, abstime=abstime@entry=0x7f148bffe7e0, private=private@entry=0, cancel=cancel@entry=true) at futex-internal.c:87
#2  0x00007f14c241a42f in __GI___futex_abstimed_wait_cancelable64 (futex_word=futex_word@entry=0x139d5488, expected=expected@entry=0, clockid=clockid@entry=1, abstime=abstime@entry=0x7f148bffe7e0, private=private@entry=0) at futex-internal.c:139
#3  0x00007f14c241d335 in __pthread_cond_wait_common (cond=0x139d5460, mutex=0x139d5438, clockid=1, abstime=0x7f148bffe7e0) at pthread_cond_wait.c:503
#4  ___pthread_cond_timedwait64 (cond=0x139d5460, mutex=0x139d5438, abstime=0x7f148bffe7e0) at pthread_cond_wait.c:643
#5  0x00007f148a2eaf39 in u_cnd_monotonic_timedwait () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#6  0x00007f148a204e6f in x11_manage_present_queue () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#7  0x00007f148a32b627 in impl_thrd_routine () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#8  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#9  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 8 (Thread 0x7f149a37f6c0 (LWP 3423)):
#0  0x00007f14c241a38e in __futex_abstimed_wait_common64 (private=0, futex_word=0x139d5560, expected=0, op=393, abstime=0x0, cancel=true) at futex-internal.c:57
#1  __futex_abstimed_wait_common (futex_word=futex_word@entry=0x139d5560, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0, cancel=cancel@entry=true) at futex-internal.c:87
#2  0x00007f14c241a42f in __GI___futex_abstimed_wait_cancelable64 (futex_word=futex_word@entry=0x139d5560, expected=expected@entry=0, clockid=clockid@entry=0, abstime=abstime@entry=0x0, private=private@entry=0) at futex-internal.c:139
#3  0x00007f14c241d010 in __pthread_cond_wait_common (cond=0x139d5538, mutex=0x139d5510, clockid=0, abstime=0x0) at pthread_cond_wait.c:503
#4  ___pthread_cond_wait (cond=0x139d5538, mutex=0x139d5510) at pthread_cond_wait.c:618
#5  0x00007f148a2eaf69 in u_cnd_monotonic_wait () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#6  0x00007f148a205b29 in x11_manage_event_queue () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#7  0x00007f148a32b627 in impl_thrd_routine () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#8  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#9  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 7 (Thread 0x7f14bd28c6c0 (LWP 3380)):
#0  syscall () at ../sysdeps/unix/sysv/linux/x86_64/syscall.S:38
#1  0x00007f14c356d600 in g_cond_wait_impl (cond=0xf3aadf8, cond@entry=0x0, mutex=mutex@entry=0xf3aadf0) at ../glib/gthread-posix.c:1026
#2  g_cond_wait (cond=cond@entry=0xf3aadf8, mutex=mutex@entry=0xf3aadf0) at ../glib/gthread.c:1686
#3  0x00007f14c35017ab in g_async_queue_pop_intern_unlocked (queue=0xf3aadf0, wait=1, end_time=-1) at ../glib/gasyncqueue.c:375
#4  0x00007f14c356dff0 in g_thread_pool_spawn_thread (data=<optimized out>) at ../glib/gthreadpool.c:297
#5  0x00007f14c356dd19 in g_thread_proxy (data=0xf3a4fd0) at ../glib/gthread.c:893
#6  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#7  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 6 (Thread 0x7f14bba896c0 (LWP 3383)):
#0  0x00007f14c2493e0e in __GI_ppoll (fds=fds@entry=0x7f14b0000bb0, nfds=nfds@entry=3, timeout=<optimized out>, timeout@entry=0x0, sigmask=sigmask@entry=0x0) at ../sysdeps/unix/sysv/linux/ppoll.c:42
#1  0x00007f14c353bb8b in ppoll (__fds=0x7f14b0000bb0, __nfds=3, __timeout=0x0, __ss=0x0) at /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/poll2.h:101
#2  g_main_context_poll_unlocked (priority=<optimized out>, context=0xf3c2bd0, timeout_usec=<optimized out>, fds=0x7f14b0000bb0, n_fds=3) at ../glib/gmain.c:4632
#3  g_main_context_iterate_unlocked (context=0xf3c2bd0, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4309
#4  0x00007f14c353c507 in g_main_loop_run (loop=0xf3c2cd0) at ../glib/gmain.c:4516
#5  0x00007f14c37d2aa6 in gdbus_shared_thread_func (user_data=0xf3c2ba0) at ../gio/gdbusprivate.c:284
#6  0x00007f14c356dd19 in g_thread_proxy (data=0xf3b8370) at ../glib/gthread.c:893
#7  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#8  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 5 (Thread 0x7f14bb2886c0 (LWP 3384)):
#0  syscall () at ../sysdeps/unix/sysv/linux/x86_64/syscall.S:38
#1  0x00007f14c356d600 in g_cond_wait_impl (cond=0xf3c4f28, cond@entry=0x2, mutex=mutex@entry=0xf3c4f20) at ../glib/gthread-posix.c:1026
#2  g_cond_wait (cond=cond@entry=0xf3c4f28, mutex=mutex@entry=0xf3c4f20) at ../glib/gthread.c:1686
#3  0x00007f14c35017ab in g_async_queue_pop_intern_unlocked (queue=0xf3c4f20, wait=1, end_time=-1) at ../glib/gasyncqueue.c:375
#4  0x00007f14c3501c67 in g_async_queue_pop (queue=0xf3c4f20) at ../glib/gasyncqueue.c:409
#5  0x00007f14c1a68231 in fc_thread_func () from /nix/store/z0kbsgnma0mijn5ssqfi3dk9z28bqlwj-pango-1.56.3/lib/libpangoft2-1.0.so.0
#6  0x00007f14c356dd19 in g_thread_proxy (data=0xf3c70a0) at ../glib/gthread.c:893
#7  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#8  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 4 (Thread 0x7f14bca8b6c0 (LWP 3381)):
#0  0x00007f14c2493e0e in __GI_ppoll (fds=fds@entry=0x7f14b4000b70, nfds=nfds@entry=1, timeout=<optimized out>, timeout@entry=0x0, sigmask=sigmask@entry=0x0) at ../sysdeps/unix/sysv/linux/ppoll.c:42
#1  0x00007f14c353bb8b in ppoll (__fds=0x7f14b4000b70, __nfds=1, __timeout=0x0, __ss=0x0) at /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/poll2.h:101
#2  g_main_context_poll_unlocked (priority=<optimized out>, context=0xf3ab130, timeout_usec=<optimized out>, fds=0x7f14b4000b70, n_fds=1) at ../glib/gmain.c:4632
#3  g_main_context_iterate_unlocked (context=context@entry=0xf3ab130, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4309
#4  0x00007f14c353c2bc in g_main_context_iteration (context=0xf3ab130, may_block=may_block@entry=1) at ../glib/gmain.c:4379
#5  0x00007f14c353c311 in glib_worker_main (data=<optimized out>) at ../glib/gmain.c:6578
#6  0x00007f14c356dd19 in g_thread_proxy (data=0xf3a4f70) at ../glib/gthread.c:893
#7  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#8  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 3 (Thread 0x7f14a899f6c0 (LWP 3396)):
#0  syscall () at ../sysdeps/unix/sysv/linux/x86_64/syscall.S:38
#1  0x00007f14c356dab0 in g_cond_wait_until_impl (cond=0xf3aada8, mutex=0xf3aada0, end_time=255503776) at ../glib/gthread-posix.c:1159
#2  g_cond_wait_until (cond=cond@entry=0xf3aada8, mutex=mutex@entry=0xf3aada0, end_time=end_time@entry=2483420971) at ../glib/gthread.c:1782
#3  0x00007f14c350177b in g_async_queue_pop_intern_unlocked (queue=0xf3aada0, wait=1, end_time=2483420971) at ../glib/gasyncqueue.c:378
#4  0x00007f14c3501df1 in g_async_queue_timeout_pop (queue=0xf3aada0, timeout=timeout@entry=15000000) at ../glib/gasyncqueue.c:501
#5  0x00007f14c356e1c5 in g_thread_pool_wait_for_new_pool () at ../glib/gthreadpool.c:169
#6  g_thread_pool_thread_proxy (data=<optimized out>) at ../glib/gthreadpool.c:394
#7  0x00007f14c356dd19 in g_thread_proxy (data=0x7f148c001320) at ../glib/gthread.c:893
#8  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#9  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 2 (Thread 0x7f14bc28a6c0 (LWP 3382)):
#0  0x00007f14c2493e0e in __GI_ppoll (fds=fds@entry=0x7f14ac000bb0, nfds=nfds@entry=1, timeout=<optimized out>, timeout@entry=0x7f14bc289780, sigmask=sigmask@entry=0x0) at ../sysdeps/unix/sysv/linux/ppoll.c:42
#1  0x00007f14c353bb8b in ppoll (__fds=0x7f14ac000bb0, __nfds=1, __timeout=0x7f14bc289780, __ss=0x0) at /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/poll2.h:101
#2  g_main_context_poll_unlocked (priority=<optimized out>, context=0xf3ad910, timeout_usec=<optimized out>, fds=0x7f14ac000bb0, n_fds=1) at ../glib/gmain.c:4632
#3  g_main_context_iterate_unlocked (context=context@entry=0xf3ad910, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4309
#4  0x00007f14c353c2bc in g_main_context_iteration (context=0xf3ad910, may_block=1) at ../glib/gmain.c:4379
#5  0x00007f14bd29be6d in dconf_gdbus_worker_thread () from /nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
#6  0x00007f14c356dd19 in g_thread_proxy (data=0xf3a4e80) at ../glib/gthread.c:893
#7  0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#8  0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78

Thread 1 (Thread 0x7f148a1976c0 (LWP 3403)):
#0  0x00007f148a337489 in util_fill_rect () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#1  0x00007f148a337775 in util_fill_box () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#2  0x00007f148a491e78 in lp_rast_clear_color () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#3  0x00007f148a492925 in rasterize_scene () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#4  0x00007f148a492eb9 in lp_rast_queue_scene () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#5  0x00007f148a4a18cb in set_scene_state.isra () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#6  0x00007f148a4902d8 in llvmpipe_flush () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#7  0x00007f148a49035a in llvmpipe_finish () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#8  0x00007f148a49045f in llvmpipe_flush_resource () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#9  0x00007f148a48e304 in llvmpipe_transfer_map_ms () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#10 0x00007f148a48e671 in llvmpipe_transfer_map () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#11 0x00007f148a337677 in util_clear_color_texture () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#12 0x00007f148a337d35 in util_clear_render_target () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#13 0x00007f148a28ab2a in clear_attachment_layers () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#14 0x00007f148a28ac2c in handle_clear_attachments () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#15 0x00007f148a29050d in lvp_execute_cmd_buffer () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#16 0x00007f148a2916fc in lvp_execute_cmds () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#17 0x00007f148a27e46b in lvp_queue_submit () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#18 0x00007f148a223436 in vk_queue_submit_final () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#19 0x00007f148a2236f4 in vk_queue_submit_thread_func () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#20 0x00007f148a32b627 in impl_thrd_routine () from /nix/store/8h8v7lbbmz957n9cns36hr2z319x1fnz-mesa-25.1.1/lib/libvulkan_lvp.so
#21 0x00007f14c241de63 in start_thread (arg=<optimized out>) at pthread_create.c:447
#22 0x00007f14c24a1dbc in __GI___clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:78
```
