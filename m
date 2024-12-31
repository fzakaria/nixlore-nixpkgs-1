From: "KamilBaczkowski" <KamilBaczkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing dialog in GNOME's Image Viewer crashes
Date: Tue, 31 Dec 2024 14:03:11 +0000
Message-ID: <369463.c2566479131@nixpkgs.nixlore.dev>
In-Reply-To: <369463@nixpkgs.nixlore.dev>
References: <369463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369463#issuecomment-2566479131
X-GitHub-Login: KamilBaczkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think I did every step correctly; `gdb` downloaded debug info for a couple of things and then I got this:
```
(gdb) bt
#0  0x00007f90487e177e in gtk_list_item_manager_model_selection_changed_cb () from /nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib/libgtk-4.so.1
#1  0x00007f90494d0f68 in g_closure_invoke (closure=0x18502170, return_value=0x0, n_param_values=3, param_values=0x7ffe37bdf770, invocation_hint=0x7ffe37bdf6c0)
    at ../gobject/gclosure.c:833
#2  0x00007f90494e5506 in signal_emit_unlocked_R (node=node@entry=0x7ffe37bdf860, detail=detail@entry=0, instance=instance@entry=0x18501e70, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffe37bdf770) at ../gobject/gsignal.c:3887
#3  0x00007f90494e6ec9 in signal_emit_valist_unlocked (instance=instance@entry=0x18501e70, signal_id=signal_id@entry=318, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffe37bdf9c0) at ../gobject/gsignal.c:3519
#4  0x00007f90494ecaa2 in g_signal_emit_valist (instance=0x18501e70, signal_id=318, detail=0, var_args=0x7ffe37bdf9c0) at ../gobject/gsignal.c:3262
#5  0x00007f90494ecb5f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3582
#6  0x00007f9048854a3f in gtk_single_selection_set_selected () from /nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib/libgtk-4.so.1
#7  0x00007f90489a279d in printer_added_cb () from /nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib/libgtk-4.so.1
#8  0x00007f90494d0f68 in g_closure_invoke (closure=0x18501f00, return_value=0x0, n_param_values=4, param_values=0x7ffe37bdfce0, invocation_hint=0x7ffe37bdfc30)
    at ../gobject/gclosure.c:833
#9  0x00007f90494e5506 in signal_emit_unlocked_R (node=node@entry=0x7ffe37bdfdf0, detail=detail@entry=0, instance=instance@entry=0x18501e70, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffe37bdfce0) at ../gobject/gsignal.c:3887
#10 0x00007f90494e6ec9 in signal_emit_valist_unlocked (instance=instance@entry=0x18501e70, signal_id=signal_id@entry=16, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffe37bdff50) at ../gobject/gsignal.c:3519
#11 0x00007f90494ecaa2 in g_signal_emit_valist (instance=0x18501e70, signal_id=16, detail=0, var_args=0x7ffe37bdff50) at ../gobject/gsignal.c:3262
#12 0x00007f90494ecb5f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3582
#13 0x00007f90488541a1 in gtk_single_selection_items_changed_cb () from /nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib/libgtk-4.so.1
#14 0x00007f90494d0f68 in g_closure_invoke (closure=0x18501ff0, return_value=0x0, n_param_values=4, param_values=0x7ffe37be0250, invocation_hint=0x7ffe37be01a0)
    at ../gobject/gclosure.c:833
#15 0x00007f90494e5506 in signal_emit_unlocked_R (node=node@entry=0x7ffe37be0360, detail=detail@entry=0, instance=instance@entry=0x18501bb0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffe37be0250) at ../gobject/gsignal.c:3887
#16 0x00007f90494e6ec9 in signal_emit_valist_unlocked (instance=instance@entry=0x18501bb0, signal_id=signal_id@entry=16, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffe37be04c0) at ../gobject/gsignal.c:3519
#17 0x00007f90494ecaa2 in g_signal_emit_valist (instance=0x18501bb0, signal_id=16, detail=0, var_args=0x7ffe37be04c0) at ../gobject/gsignal.c:3262
#18 0x00007f90494ecb5f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3582
#19 0x00007f904878bbe5 in gtk_filter_list_model_items_changed_cb () from /nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib/libgtk-4.so.1
#20 0x00007f90494d0f68 in g_closure_invoke (closure=0x18501c20, return_value=0x0, n_param_values=4, param_values=0x7ffe37be07a0, invocation_hint=0x7ffe37be06f0)
    at ../gobject/gclosure.c:833
#21 0x00007f90494e5506 in signal_emit_unlocked_R (node=node@entry=0x7ffe37be08b0, detail=detail@entry=0, instance=instance@entry=0x18500de0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffe37be07a0) at ../gobject/gsignal.c:3887
#22 0x00007f90494e6ec9 in signal_emit_valist_unlocked (instance=instance@entry=0x18500de0, signal_id=signal_id@entry=16, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffe37be0a10) at ../gobject/gsignal.c:3519
#23 0x00007f90494ecaa2 in g_signal_emit_valist (instance=0x18500de0, signal_id=16, detail=0, var_args=0x7ffe37be0a10) at ../gobject/gsignal.c:3262
#24 0x00007f90494ecb5f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3582
#25 0x00007f904885f56f in gtk_sort_list_model_items_changed_cb () from /nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib/libgtk-4.so.1
#26 0x00007f90494d0f68 in g_closure_invoke (closure=0x18501440, return_value=0x0, n_param_values=4, param_values=0x7ffe37be1000, invocation_hint=0x7ffe37be0f50)
    at ../gobject/gclosure.c:833
#27 0x00007f90494e5506 in signal_emit_unlocked_R (node=node@entry=0x7ffe37be1110, detail=detail@entry=0, instance=instance@entry=0x184cfde0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffe37be1000) at ../gobject/gsignal.c:3887
#28 0x00007f90494e6ec9 in signal_emit_valist_unlocked (instance=instance@entry=0x184cfde0, signal_id=signal_id@entry=16, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffe37be1270) at ../gobject/gsignal.c:3519
#29 0x00007f90494ecaa2 in g_signal_emit_valist (instance=0x184cfde0, signal_id=16, detail=0, var_args=0x7ffe37be1270) at ../gobject/gsignal.c:3262
#30 0x00007f90494ecb5f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3582
#31 0x00007f904878e838 in gtk_flatten_list_model_items_changed_cb () from /nix/store/8jmgi2qf0fps4r5g0ws88ksz3bi610gc-gtk4-4.16.3/lib/libgtk-4.so.1
#32 0x00007f90494d0f68 in g_closure_invoke (closure=0x185006b0, return_value=0x0, n_param_values=4, param_values=0x7ffe37be1560, invocation_hint=0x7ffe37be14b0)
--Type <RET> for more, q to quit, c to continue without paging--c
    at ../gobject/gclosure.c:833
#33 0x00007f90494e5506 in signal_emit_unlocked_R (node=node@entry=0x7ffe37be1670, detail=detail@entry=0, instance=instance@entry=0x183d32c0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffe37be1560) at ../gobject/gsignal.c:3887
#34 0x00007f90494e6ec9 in signal_emit_valist_unlocked (instance=instance@entry=0x183d32c0, signal_id=signal_id@entry=16, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffe37be17d0) at ../gobject/gsignal.c:3519
#35 0x00007f90494ecaa2 in g_signal_emit_valist (instance=0x183d32c0, signal_id=16, detail=0, var_args=0x7ffe37be17d0) at ../gobject/gsignal.c:3262
#36 0x00007f90494ecb5f in g_signal_emit (instance=instance@entry=0x183d32c0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3582
#37 0x00007f90492dabff in g_list_model_items_changed (list=list@entry=0x183d32c0, position=position@entry=0, removed=removed@entry=0, added=added@entry=1)
    at ../gio/glistmodel.c:314
#38 0x00007f90492db573 in g_list_store_items_changed (store=0x183d32c0, position=0, removed=0, added=1) at ../gio/gliststore.c:82
#39 g_list_store_append (store=0x183d32c0, item=0x18792de0) at ../gio/gliststore.c:387
#40 0x00007f9034ba0809 in cups_create_printer (cups_backend=cups_backend@entry=0x183d31e0, info=info@entry=0x18792c90) at ../modules/printbackends/gtkprintbackendcups.c:2538
#41 0x00007f9034ba693f in cups_request_printer_list_cb (cups_backend=0x183d31e0, result=<optimized out>, user_data=<optimized out>)
    at ../modules/printbackends/gtkprintbackendcups.c:3779
#42 0x00007f9034b9e6d1 in cups_dispatch_watch_dispatch (source=0x18500160, callback=0x7f9034ba6170 <cups_request_printer_list_cb>, user_data=0x184fc580)
    at ../modules/printbackends/gtkprintbackendcups.c:1588
#43 0x00007f904957fe21 in g_main_dispatch (context=0x17eeb8d0) at ../glib/gmain.c:3357
#44 g_main_context_dispatch_unlocked (context=context@entry=0x17eeb8d0) at ../glib/gmain.c:4208
#45 0x00007f90495820e0 in g_main_context_iterate_unlocked (context=0x17eeb8d0, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4273
#46 0x00007f9049582b5f in g_main_loop_run (loop=0x17f491b0) at ../glib/gmain.c:4475
#47 0x00000000004108c8 in main ()
```
