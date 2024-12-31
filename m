From: "KamilBaczkowski" <KamilBaczkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing dialog in GNOME's Image Viewer crashes
Date: Tue, 31 Dec 2024 18:21:37 +0000
Message-ID: <369463.c2566642111@nixpkgs.nixlore.dev>
In-Reply-To: <369463@nixpkgs.nixlore.dev>
References: <369463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369463#issuecomment-2566642111
X-GitHub-Login: KamilBaczkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this good?
```
(gdb) bt
#0  gtk_list_item_manager_model_selection_changed_cb (model=<optimized out>, position=2, n_items=1, self=0x2d539870 [GtkListItemManager]) at ../gtk/gtklistitemmanager.c:1692
#5  0x00007fec16b92b5f in <emit signal 'selection-changed' on instance 0x2d6a1f50 [GtkSingleSelection]>
    (instance=instance@entry=0x2d6a1f50, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3582
    #1  0x00007fec16b76f68 in g_closure_invoke (closure=0x2d3d7bc0, return_value=0x0, n_param_values=3, param_values=0x7ffefb4396c0, invocation_hint=0x7ffefb439610)
    at ../gobject/gclosure.c:833
    #2  0x00007fec16b8b506 in signal_emit_unlocked_R
    (node=node@entry=0x7ffefb4397b0, detail=detail@entry=0, instance=instance@entry=0x2d6a1f50, emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffefb4396c0) at ../gobject/gsignal.c:3887
    #3  0x00007fec16b8cec9 in signal_emit_valist_unlocked
    (instance=instance@entry=0x2d6a1f50, signal_id=signal_id@entry=336, detail=detail@entry=0, var_args=var_args@entry=0x7ffefb439910) at ../gobject/gsignal.c:3519
    #4  0x00007fec16b92aa2 in g_signal_emit_valist (instance=0x2d6a1f50, signal_id=336, detail=0, var_args=0x7ffefb439910) at ../gobject/gsignal.c:3262
#6  0x00007fec15e43d3b in gtk_selection_model_selection_changed (model=model@entry=0x2d6a1f50, position=position@entry=2, n_items=n_items@entry=1)
    at ../gtk/gtkselectionmodel.c:562
#7  0x00007fec15e54a3f in gtk_single_selection_set_selected (self=0x2d6a1f50 [GtkSingleSelection], position=2) at ../gtk/gtksingleselection.c:689
#8  gtk_single_selection_set_selected (self=self@entry=0x2d6a1f50 [GtkSingleSelection], position=position@entry=2) at ../gtk/gtksingleselection.c:658
#9  0x00007fec15fa279d in printer_added_cb (model=0x2d6a1f50, position=<optimized out>, removed=<optimized out>, added=<optimized out>, dialog=0x2d345a10 [GtkPrintUnixDialog])
    at ../gtk/print/gtkprintunixdialog.c:1079
#14 0x00007fec16b92b5f in <emit signal 'items-changed' on instance 0x2d6a1f50 [GtkSingleSelection]>
    (instance=instance@entry=0x2d6a1f50, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3582
    #10 0x00007fec16b76f68 in g_closure_invoke (closure=0x2d3d7990, return_value=0x0, n_param_values=4, param_values=0x7ffefb439c30, invocation_hint=0x7ffefb439b80)
    at ../gobject/gclosure.c:833
    #11 0x00007fec16b8b506 in signal_emit_unlocked_R
    (node=node@entry=0x7ffefb439d40, detail=detail@entry=0, instance=instance@entry=0x2d6a1f50, emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffefb439c30) at ../gobject/gsignal.c:3887
    #12 0x00007fec16b8cec9 in signal_emit_valist_unlocked
    (instance=instance@entry=0x2d6a1f50, signal_id=signal_id@entry=16, detail=detail@entry=0, var_args=var_args@entry=0x7ffefb439ea0) at ../gobject/gsignal.c:3519
    #13 0x00007fec16b92aa2 in g_signal_emit_valist (instance=0x2d6a1f50, signal_id=16, detail=0, var_args=0x7ffefb439ea0) at ../gobject/gsignal.c:3262
#15 0x00007fec168dabff in g_list_model_items_changed (list=list@entry=0x2d6a1f50, position=position@entry=2, removed=removed@entry=0, added=added@entry=1)
    at ../gio/glistmodel.c:314
#16 0x00007fec15e541a1 in gtk_single_selection_items_changed_cb (model=<optimized out>, position=2, removed=0, added=1, self=0x2d6a1f50 [GtkSingleSelection])
    at ../gtk/gtksingleselection.c:305
#21 0x00007fec16b92b5f in <emit signal 'items-changed' on instance 0x2d3d7780 [GtkFilterListModel]>
    (instance=instance@entry=0x2d3d7780, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3582
    #17 0x00007fec16b76f68 in g_closure_invoke (closure=0x2d3d7a80, return_value=0x0, n_param_values=4, param_values=0x7ffefb43a1a0, invocation_hint=0x7ffefb43a0f0)
    at ../gobject/gclosure.c:833
    #18 0x00007fec16b8b506 in signal_emit_unlocked_R
    (node=node@entry=0x7ffefb43a2b0, detail=detail@entry=0, instance=instance@entry=0x2d3d7780, emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffefb43a1a0) at ../gobject/gsignal.c:3887
    #19 0x00007fec16b8cec9 in signal_emit_valist_unlocked
    (instance=instance@entry=0x2d3d7780, signal_id=signal_id@entry=16, detail=detail@entry=0, var_args=var_args@entry=0x7ffefb43a410) at ../gobject/gsignal.c:3519
    #20 0x00007fec16b92aa2 in g_signal_emit_valist (instance=0x2d3d7780, signal_id=16, detail=0, var_args=0x7ffefb43a410) at ../gobject/gsignal.c:3262
#22 0x00007fec168dabff in g_list_model_items_changed (list=list@entry=0x2d3d7780, position=position@entry=2, removed=removed@entry=0, added=added@entry=1)
    at ../gio/glistmodel.c:314
#23 0x00007fec15d8bbe5 in gtk_filter_list_model_items_changed_cb
    (model=<optimized out>, position=<optimized out>, removed=0, added=<optimized out>, self=0x2d3d7780 [GtkFilterListModel]) at ../gtk/gtkfilterlistmodel.c:416
#28 0x00007fec16b92b5f in <emit signal 'items-changed' on instance 0x2d81ff80 [GtkSortListModel]>
--Type <RET> for more, q to quit, c to continue without paging--c
    (instance=instance@entry=0x2d81ff80, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3582
    #24 0x00007fec16b76f68 in g_closure_invoke (closure=0x2d3d77f0, return_value=0x0, n_param_values=4, param_values=0x7ffefb43a6f0, invocation_hint=0x7ffefb43a640)
    at ../gobject/gclosure.c:833
    #25 0x00007fec16b8b506 in signal_emit_unlocked_R
    (node=node@entry=0x7ffefb43a800, detail=detail@entry=0, instance=instance@entry=0x2d81ff80, emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffefb43a6f0) at ../gobject/gsignal.c:3887
    #26 0x00007fec16b8cec9 in signal_emit_valist_unlocked
    (instance=instance@entry=0x2d81ff80, signal_id=signal_id@entry=16, detail=detail@entry=0, var_args=var_args@entry=0x7ffefb43a960) at ../gobject/gsignal.c:3519
    #27 0x00007fec16b92aa2 in g_signal_emit_valist (instance=0x2d81ff80, signal_id=16, detail=0, var_args=0x7ffefb43a960) at ../gobject/gsignal.c:3262
#29 0x00007fec168dabff in g_list_model_items_changed (list=list@entry=0x2d81ff80, position=position@entry=2, removed=removed@entry=0, added=added@entry=1)
    at ../gio/glistmodel.c:314
#30 0x00007fec15e5f56f in gtk_sort_list_model_items_changed_cb
    (model=<optimized out>, position=<optimized out>, removed=0, added=<optimized out>, self=0x2d81ff80 [GtkSortListModel]) at ../gtk/gtksortlistmodel.c:795
#35 0x00007fec16b92b5f in <emit signal 'items-changed' on instance 0x2d7eebe0 [GtkFlattenListModel]>
    (instance=instance@entry=0x2d7eebe0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3582
    #31 0x00007fec16b76f68 in g_closure_invoke (closure=0x2d8205e0, return_value=0x0, n_param_values=4, param_values=0x7ffefb43af50, invocation_hint=0x7ffefb43aea0)
    at ../gobject/gclosure.c:833
    #32 0x00007fec16b8b506 in signal_emit_unlocked_R
    (node=node@entry=0x7ffefb43b060, detail=detail@entry=0, instance=instance@entry=0x2d7eebe0, emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffefb43af50) at ../gobject/gsignal.c:3887
    #33 0x00007fec16b8cec9 in signal_emit_valist_unlocked
    (instance=instance@entry=0x2d7eebe0, signal_id=signal_id@entry=16, detail=detail@entry=0, var_args=var_args@entry=0x7ffefb43b1c0) at ../gobject/gsignal.c:3519
    #34 0x00007fec16b92aa2 in g_signal_emit_valist (instance=0x2d7eebe0, signal_id=16, detail=0, var_args=0x7ffefb43b1c0) at ../gobject/gsignal.c:3262
#36 0x00007fec168dabff in g_list_model_items_changed (list=list@entry=0x2d7eebe0, position=position@entry=1, removed=removed@entry=0, added=added@entry=1)
    at ../gio/glistmodel.c:314
#37 0x00007fec15d8e838 in gtk_flatten_list_model_items_changed_cb (model=<optimized out>, position=<optimized out>, removed=0, added=1, _node=<optimized out>)
    at ../gtk/gtkflattenlistmodel.c:274
#42 0x00007fec16b92b5f in <emit signal 'items-changed' on instance 0x2d6f7ab0 [GListStore]>
    (instance=instance@entry=0x2d6f7ab0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3582
    #38 0x00007fec16b76f68 in g_closure_invoke (closure=0x2d7eec60, return_value=0x0, n_param_values=4, param_values=0x7ffefb43b4b0, invocation_hint=0x7ffefb43b400)
    at ../gobject/gclosure.c:833
    #39 0x00007fec16b8b506 in signal_emit_unlocked_R
    (node=node@entry=0x7ffefb43b5c0, detail=detail@entry=0, instance=instance@entry=0x2d6f7ab0, emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffefb43b4b0) at ../gobject/gsignal.c:3887
    #40 0x00007fec16b8cec9 in signal_emit_valist_unlocked
    (instance=instance@entry=0x2d6f7ab0, signal_id=signal_id@entry=16, detail=detail@entry=0, var_args=var_args@entry=0x7ffefb43b720) at ../gobject/gsignal.c:3519
    #41 0x00007fec16b92aa2 in g_signal_emit_valist (instance=0x2d6f7ab0, signal_id=16, detail=0, var_args=0x7ffefb43b720) at ../gobject/gsignal.c:3262
#43 0x00007fec168dabff in g_list_model_items_changed (list=list@entry=0x2d6f7ab0, position=position@entry=1, removed=removed@entry=0, added=added@entry=1)
    at ../gio/glistmodel.c:314
#44 0x00007fec168db573 in g_list_store_items_changed (store=0x2d6f7ab0 [GListStore], position=1, removed=0, added=1) at ../gio/gliststore.c:82
#45 g_list_store_append (store=0x2d6f7ab0 [GListStore], item=item@entry=0x2d9ecfb0) at ../gio/gliststore.c:387
#46 0x00007fec15f98a27 in gtk_print_backend_add_printer (backend=backend@entry=0x2d6f79d0 [GtkPrintBackendCups], printer=printer@entry=0x2d9ecfb0 [GtkPrinterCups])
    at ../gtk/print/gtkprintbackend.c:421
#47 0x00007fec041b8809 in cups_create_printer (cups_backend=cups_backend@entry=0x2d6f79d0 [GtkPrintBackendCups], info=info@entry=0x2d9ece60)
    at ../modules/printbackends/gtkprintbackendcups.c:2538
#48 0x00007fec041be93f in cups_request_printer_list_cb (cups_backend=0x2d6f79d0 [GtkPrintBackendCups], result=<optimized out>, user_data=<optimized out>)
    at ../modules/printbackends/gtkprintbackendcups.c:3779
#49 0x00007fec041b66d1 in cups_dispatch_watch_dispatch (source=0x2d817270, callback=0x7fec041be170 <cups_request_printer_list_cb>, user_data=0x2d813690)
    at ../modules/printbackends/gtkprintbackendcups.c:1588
#50 0x00007fec16c25e21 in g_main_dispatch (context=0x2d1cb8d0) at ../glib/gmain.c:3357
#51 g_main_context_dispatch_unlocked (context=context@entry=0x2d1cb8d0) at ../glib/gmain.c:4208
#52 0x00007fec16c280e0 in g_main_context_iterate_unlocked (context=0x2d1cb8d0, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4273
#53 0x00007fec16c28b5f in g_main_loop_run (loop=0x2d228550) at ../glib/gmain.c:4475
#54 0x00000000004108c8 in main ()
```
