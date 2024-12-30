From: "KamilBaczkowski" <KamilBaczkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printing dialog in GNOME's Image Viewer crashes
Date: Mon, 30 Dec 2024 18:33:06 +0000
Message-ID: <369463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369463
X-GitHub-Login: KamilBaczkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I can't print using GNOME's Image Viewer app.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Open any image in the Image Viewer app
2. Use the printing functionality
3. The printing window appears for a moment and then disappears

## Expected behavior

The printing window should stay in place

## Additional context

I checked the system journal and got this:
```
gru 30 19:22:38 kavelachowo dbus-daemon[2148]: [session uid=1000 pid=2148] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.gnome' unit='xdg-desktop-portal-gnome.service' requested by ':1.56' (uid=1000 pid=3143 comm="/nix/store/w19i70qph6lfmbl55gbn55rs8j2d22hb-xdg-de" label="kernel")
gru 30 19:22:38 kavelachowo systemd[2128]: Starting Portal service (GNOME implementation)...
gru 30 19:22:38 kavelachowo dbus-daemon[2148]: [session uid=1000 pid=2148] Successfully activated service 'org.freedesktop.impl.portal.desktop.gnome'
gru 30 19:22:38 kavelachowo systemd[2128]: Started Portal service (GNOME implementation).
gru 30 19:22:38 kavelachowo kernel: .xdg-desktop-po[494278]: segfault at 8 ip 00007f0166fe177e sp 00007ffcde0d1430 error 4 in libgtk-4.so.1.1600.3[7f0166ed4000+4e7000] likely on CPU 5 (core 5, socket 0)
gru 30 19:22:38 kavelachowo kernel: Code: 00 00 00 0f 85 d3 00 00 00 48 83 c4 10 48 89 df 5b 5d 41 5c 41 5d 41 5e e9 ff 32 1a 00 0f 1f 80 00 00 00 00 31 db 85 ed 74 72 <48> 83 7b 08 00 74 06 8b 03 85 c0 74 35 8b 43 10 41 01 c4 39 e8 0f
gru 30 19:22:38 kavelachowo systemd-coredump[494295]: Process 494278 (.xdg-desktop-po) of user 1000 terminated abnormally with signal 11/SEGV, processing...
gru 30 19:22:38 kavelachowo systemd[1]: Started Process Core Dump (PID 494295/UID 0).
gru 30 19:22:38 kavelachowo systemd-timesyncd[459712]: Network configuration changed, trying to establish connection.
gru 30 19:22:38 kavelachowo systemd-timesyncd[459712]: Network configuration changed, trying to establish connection.
gru 30 19:22:38 kavelachowo systemd-timesyncd[459712]: Network configuration changed, trying to establish connection.
gru 30 19:22:38 kavelachowo systemd-timesyncd[459712]: Contacted time server 54.37.233.160:123 (0.nixos.pool.ntp.org).
gru 30 19:22:38 kavelachowo systemd-coredump[494296]: [🡕] Process 494278 (.xdg-desktop-po) of user 1000 dumped core.
                                                      
                                                      Module librsvg-2.so.2 without build-id.
                                                      Module libpixbufloader-svg.so without build-id.
                                                      Module libdrm_amdgpu.so.1 without build-id.
                                                      Module libdrm.so.2 without build-id.
                                                      Module libxcb-keysyms.so.1 without build-id.
                                                      Module libxshmfence.so.1 without build-id.
                                                      Module libxcb-randr.so.0 without build-id.
                                                      Module libxcb-sync.so.1 without build-id.
                                                      Module libxcb-xfixes.so.0 without build-id.
                                                      Module libxcb-present.so.0 without build-id.
                                                      Module libxcb-dri3.so.0 without build-id.
                                                      Module libX11-xcb.so.1 without build-id.
                                                      Module libgmp.so.10 without build-id.
                                                      Module libhogweed.so.6 without build-id.
                                                      Module libnettle.so.8 without build-id.
                                                      Module libtasn1.so.6 without build-id.
                                                      Module libp11-kit.so.0 without build-id.
                                                      Module libssp.so.0 without build-id.
                                                      Module libgnutls.so.30 without build-id.
                                                      Module libavahi-client.so.3 without build-id.
                                                      Module libavahi-common.so.3 without build-id.
                                                      Module libcups.so.2 without build-id.
                                                      Module libdconfsettings.so without build-id.
                                                      Module libkeyutils.so.1 without build-id.
                                                      Module libkrb5support.so.0 without build-id.
                                                      Module libcom_err.so.3 without build-id.
                                                      Module libk5crypto.so.3 without build-id.
                                                      Module libkrb5.so.3 without build-id.
                                                      Module libunistring.so.5 without build-id.
                                                      Module libgssapi_krb5.so.2 without build-id.
                                                      Module libpsl.so.5 without build-id.
                                                      Module libssh2.so.1 without build-id.
                                                      Module libidn2.so.0 without build-id.
                                                      Module libnghttp2.so.14 without build-id.
                                                      Module libgcc_s.so.1 without build-id.
                                                      Module libstdc++.so.6 without build-id.
                                                      Module libsharpyuv.so.0 without build-id.
                                                      Module libdatrie.so.1 without build-id.
                                                      Module libyaml-0.so.2 without build-id.
                                                      Module libxmlb.so.2 without build-id.
                                                      Module libcap.so.2 without build-id.
                                                      Module libXdmcp.so.6 without build-id.
                                                      Module libXau.so.6 without build-id.
                                                      Module libdeflate.so.0 without build-id.
                                                      Module libLerc.so.4 without build-id.
                                                      Module liblzma.so.5 without build-id.
                                                      Module libzstd.so.1 without build-id.
                                                      Module libwebp.so.7 without build-id.
                                                      Module libxml2.so.2 without build-id.
                                                      Module libjson-glib-1.0.so.0 without build-id.
                                                      Module libgraphite2.so.3 without build-id.
                                                      Module libthai.so.0 without build-id.
                                                      Module libbrotlicommon.so.1 without build-id.
                                                      Module libappstream.so.5 without build-id.
                                                      Module libseccomp.so.2 without build-id.
                                                      Module libxkbregistry.so.0 without build-id.
                                                      Module libxcb-shm.so.0 without build-id.
                                                      Module libxcb-render.so.0 without build-id.
                                                      Module libxcb.so.1 without build-id.
                                                      Module libXrender.so.1 without build-id.
                                                      Module libXinerama.so.1 without build-id.
                                                      Module libXrandr.so.2 without build-id.
                                                      Module libXfixes.so.3 without build-id.
                                                      Module libXdamage.so.1 without build-id.
                                                      Module libXcursor.so.1 without build-id.
                                                      Module libXext.so.6 without build-id.
                                                      Module libxkbcommon.so.0 without build-id.
                                                      Module libjpeg.so.62 without build-id.
                                                      Module libtiff.so.6 without build-id.
                                                      Module libvulkan.so.1 without build-id.
                                                      Module libtinysparql-3.0.so.0 without build-id.
                                                      Module libpangoft2-1.0.so.0 without build-id.
                                                      Module libXi.so.6 without build-id.
                                                      Module libepoxy.so.0 without build-id.
                                                      Module libfribidi.so.0 without build-id.
                                                      Module libharfbuzz-subset.so.0 without build-id.
                                                      Module libharfbuzz.so.0 without build-id.
                                                      Module libpango-1.0.so.0 without build-id.
                                                      Module libpangocairo-1.0.so.0 without build-id.
                                                      Module libffi.so.8 without build-id.
                                                      Module libselinux.so.1 without build-id.
                                                      Module libpcre2-8.so.0 without build-id.
                                                      Module libexpat.so.1 without build-id.
                                                      Module libbrotlidec.so.1 without build-id.
                                                      Module libpng16.so.16 without build-id.
                                                      Module libbz2.so.1 without build-id.
                                                      Module libz.so.1 without build-id.
                                                      Module libfreetype.so.6 without build-id.
                                                      Module libX11.so.6 without build-id.
                                                      Module libgraphene-1.0.so.0 without build-id.
                                                      Module libfontconfig.so.1 without build-id.
                                                      Module .xdg-desktop-portal-gnome-wrapped without build-id.
                                                      Stack trace of thread 494278:
                                                      #0  0x00007f0166fe177e gtk_list_item_manager_model_selection_changed_cb (libgtk-4.so.1 + 0x1e177e)
                                                      #1  0x00007f0167c31f68 g_closure_invoke (libgobject-2.0.so.0 + 0x17f68)
                                                      #2  0x00007f0167c46506 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c506)
                                                      #3  0x00007f0167c47ec9 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2dec9)
                                                      #4  0x00007f0167c4daa2 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33aa2)
                                                      #5  0x00007f0167c4db5f g_signal_emit (libgobject-2.0.so.0 + 0x33b5f)
                                                      #6  0x00007f0167054a3f gtk_single_selection_set_selected (libgtk-4.so.1 + 0x254a3f)
                                                      #7  0x00007f01671a279d printer_added_cb (libgtk-4.so.1 + 0x3a279d)
                                                      #8  0x00007f0167c31f68 g_closure_invoke (libgobject-2.0.so.0 + 0x17f68)
                                                      #9  0x00007f0167c46506 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c506)
                                                      #10 0x00007f0167c47ec9 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2dec9)
                                                      #11 0x00007f0167c4daa2 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33aa2)
                                                      #12 0x00007f0167c4db5f g_signal_emit (libgobject-2.0.so.0 + 0x33b5f)
                                                      #13 0x00007f01670541a1 gtk_single_selection_items_changed_cb (libgtk-4.so.1 + 0x2541a1)
                                                      #14 0x00007f0167c31f68 g_closure_invoke (libgobject-2.0.so.0 + 0x17f68)
                                                      #15 0x00007f0167c46506 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c506)
                                                      #16 0x00007f0167c47ec9 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2dec9)
                                                      #17 0x00007f0167c4daa2 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33aa2)
                                                      #18 0x00007f0167c4db5f g_signal_emit (libgobject-2.0.so.0 + 0x33b5f)
                                                      #19 0x00007f0166f8bbe5 gtk_filter_list_model_items_changed_cb (libgtk-4.so.1 + 0x18bbe5)
                                                      #20 0x00007f0167c31f68 g_closure_invoke (libgobject-2.0.so.0 + 0x17f68)
                                                      #21 0x00007f0167c46506 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c506)
                                                      #22 0x00007f0167c47ec9 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2dec9)
                                                      #23 0x00007f0167c4daa2 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33aa2)
                                                      #24 0x00007f0167c4db5f g_signal_emit (libgobject-2.0.so.0 + 0x33b5f)
                                                      #25 0x00007f016705f56f gtk_sort_list_model_items_changed_cb (libgtk-4.so.1 + 0x25f56f)
                                                      #26 0x00007f0167c31f68 g_closure_invoke (libgobject-2.0.so.0 + 0x17f68)
                                                      #27 0x00007f0167c46506 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c506)
                                                      #28 0x00007f0167c47ec9 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2dec9)
                                                      #29 0x00007f0167c4daa2 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33aa2)
                                                      #30 0x00007f0167c4db5f g_signal_emit (libgobject-2.0.so.0 + 0x33b5f)
                                                      #31 0x00007f0166f8e838 gtk_flatten_list_model_items_changed_cb (libgtk-4.so.1 + 0x18e838)
                                                      #32 0x00007f0167c31f68 g_closure_invoke (libgobject-2.0.so.0 + 0x17f68)
                                                      #33 0x00007f0167c46506 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2c506)
                                                      #34 0x00007f0167c47ec9 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2dec9)
                                                      #35 0x00007f0167c4daa2 g_signal_emit_valist (libgobject-2.0.so.0 + 0x33aa2)
                                                      #36 0x00007f0167c4db5f g_signal_emit (libgobject-2.0.so.0 + 0x33b5f)
                                                      #37 0x00007f0167adb573 g_list_store_append (libgio-2.0.so.0 + 0xdb573)
                                                      #38 0x00007f01543a5809 cups_create_printer (libprintbackend-cups.so + 0x10809)
                                                      #39 0x00007f01543ab93f cups_request_printer_list_cb (libprintbackend-cups.so + 0x1693f)
                                                      #40 0x00007f01543a36d1 cups_dispatch_watch_dispatch (libprintbackend-cups.so + 0xe6d1)
                                                      #41 0x00007f0167ce0e21 g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x60e21)
                                                      #42 0x00007f0167ce30e0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x630e0)
                                                      #43 0x00007f0167ce3b5f g_main_loop_run (libglib-2.0.so.0 + 0x63b5f)
                                                      #44 0x00000000004108c8 main (.xdg-desktop-portal-gnome-wrapped + 0x108c8)
                                                      #45 0x00007f016662a1fc __libc_start_call_main (libc.so.6 + 0x2a1fc)
                                                      #46 0x00007f016662a2b9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a2b9)
                                                      #47 0x0000000000410ab5 _start (.xdg-desktop-portal-gnome-wrapped + 0x10ab5)
                                                      
                                                      Stack trace of thread 494281:
                                                      #0  0x00007f016670bdcf __poll (libc.so.6 + 0x10bdcf)
                                                      #1  0x00007f0167ab33d9 g_socket_condition_check (libgio-2.0.so.0 + 0xb33d9)
                                                      #2  0x00007f0167b35bff _g_socket_read_with_control_messages (libgio-2.0.so.0 + 0x135bff)
                                                      #3  0x00007f0167b35d31 _g_dbus_worker_do_read_unlocked (libgio-2.0.so.0 + 0x135d31)
                                                      #4  0x00007f0167b37e1c _g_dbus_worker_do_read_cb (libgio-2.0.so.0 + 0x137e1c)
                                                      #5  0x00007f0167ac41d4 g_task_return_now (libgio-2.0.so.0 + 0xc41d4)
                                                      #6  0x00007f0167ac4209 complete_in_idle_cb (libgio-2.0.so.0 + 0xc4209)
                                                      #7  0x00007f0167cde4de g_idle_dispatch (libglib-2.0.so.0 + 0x5e4de)
                                                      #8  0x00007f0167ce0e21 g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x60e21)
                                                      #9  0x00007f0167ce30e0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x630e0)
                                                      #10 0x00007f0167ce3b5f g_main_loop_run (libglib-2.0.so.0 + 0x63b5f)
                                                      #11 0x00007f0167b35e26 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x135e26)
                                                      #12 0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #13 0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #14 0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494279:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d13f50 g_cond_wait (libglib-2.0.so.0 + 0x93f50)
                                                      #2  0x00007f0167ca97cb g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297cb)
                                                      #3  0x00007f0167d148e2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x948e2)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494283:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d13f50 g_cond_wait (libglib-2.0.so.0 + 0x93f50)
                                                      #2  0x00007f0167ca97cb g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297cb)
                                                      #3  0x00007f0167ca9c87 g_async_queue_pop (libglib-2.0.so.0 + 0x29c87)
                                                      #4  0x00007f016606e441 fc_thread_func (libpangoft2-1.0.so.0 + 0xd441)
                                                      #5  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #6  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #7  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494282:
                                                      #0  0x00007f016670c3ce ppoll (libc.so.6 + 0x10c3ce)
                                                      #1  0x00007f0167ce31db g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x631db)
                                                      #2  0x00007f0167ce391c g_main_context_iteration (libglib-2.0.so.0 + 0x6391c)
                                                      #3  0x00007f0164326e2d dconf_gdbus_worker_thread (libdconfsettings.so + 0xce2d)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494284:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d14400 g_cond_wait_until (libglib-2.0.so.0 + 0x94400)
                                                      #2  0x00007f0167ca979b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2979b)
                                                      #3  0x00007f0167d14c82 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x94c82)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494280:
                                                      #0  0x00007f016670c3ce ppoll (libc.so.6 + 0x10c3ce)
                                                      #1  0x00007f0167ce31db g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x631db)
                                                      #2  0x00007f0167ce391c g_main_context_iteration (libglib-2.0.so.0 + 0x6391c)
                                                      #3  0x00007f0167ce3971 glib_worker_main (libglib-2.0.so.0 + 0x63971)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494286:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d14400 g_cond_wait_until (libglib-2.0.so.0 + 0x94400)
                                                      #2  0x00007f0167ca979b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2979b)
                                                      #3  0x00007f0167d14c82 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x94c82)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494285:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d14400 g_cond_wait_until (libglib-2.0.so.0 + 0x94400)
                                                      #2  0x00007f0167ca979b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2979b)
                                                      #3  0x00007f0167d14c82 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x94c82)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494287:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d14400 g_cond_wait_until (libglib-2.0.so.0 + 0x94400)
                                                      #2  0x00007f0167ca979b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2979b)
                                                      #3  0x00007f0167d14c82 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x94c82)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494291:
                                                      #0  0x00007f0166692fde __futex_abstimed_wait_common (libc.so.6 + 0x92fde)
                                                      #1  0x00007f0166695c50 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x95c50)
                                                      #2  0x00007f0114699b09 cnd_wait (libvulkan_radeon.so + 0x299b09)
                                                      #3  0x00007f01146719fb util_queue_thread_func (libvulkan_radeon.so + 0x2719fb)
                                                      #4  0x00007f0114699a67 impl_thrd_routine (libvulkan_radeon.so + 0x299a67)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494289:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d14400 g_cond_wait_until (libglib-2.0.so.0 + 0x94400)
                                                      #2  0x00007f0167ca979b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2979b)
                                                      #3  0x00007f0167d14c82 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x94c82)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494294:
                                                      #0  0x00007f0166692fde __futex_abstimed_wait_common (libc.so.6 + 0x92fde)
                                                      #1  0x00007f0166695c50 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x95c50)
                                                      #2  0x00007f0114699b09 cnd_wait (libvulkan_radeon.so + 0x299b09)
                                                      #3  0x00007f01146719fb util_queue_thread_func (libvulkan_radeon.so + 0x2719fb)
                                                      #4  0x00007f0114699a67 impl_thrd_routine (libvulkan_radeon.so + 0x299a67)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494292:
                                                      #0  0x00007f0166692fde __futex_abstimed_wait_common (libc.so.6 + 0x92fde)
                                                      #1  0x00007f0166695c50 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x95c50)
                                                      #2  0x00007f0114699b09 cnd_wait (libvulkan_radeon.so + 0x299b09)
                                                      #3  0x00007f01146719fb util_queue_thread_func (libvulkan_radeon.so + 0x2719fb)
                                                      #4  0x00007f0114699a67 impl_thrd_routine (libvulkan_radeon.so + 0x299a67)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494293:
                                                      #0  0x00007f0166692fde __futex_abstimed_wait_common (libc.so.6 + 0x92fde)
                                                      #1  0x00007f0166695c50 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x95c50)
                                                      #2  0x00007f0114699b09 cnd_wait (libvulkan_radeon.so + 0x299b09)
                                                      #3  0x00007f01146719fb util_queue_thread_func (libvulkan_radeon.so + 0x2719fb)
                                                      #4  0x00007f0114699a67 impl_thrd_routine (libvulkan_radeon.so + 0x299a67)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      
                                                      Stack trace of thread 494288:
                                                      #0  0x00007f0166717f9d syscall (libc.so.6 + 0x117f9d)
                                                      #1  0x00007f0167d14400 g_cond_wait_until (libglib-2.0.so.0 + 0x94400)
                                                      #2  0x00007f0167ca979b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2979b)
                                                      #3  0x00007f0167d14c82 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x94c82)
                                                      #4  0x00007f0167d1463e g_thread_proxy (libglib-2.0.so.0 + 0x9463e)
                                                      #5  0x00007f0166696a72 start_thread (libc.so.6 + 0x96a72)
                                                      #6  0x00007f016671a23c __clone3 (libc.so.6 + 0x11a23c)
                                                      ELF object binary architecture: AMD x86-64
gru 30 19:22:38 kavelachowo systemd[2128]: xdg-desktop-portal-gnome.service: Main process exited, code=dumped, status=11/SEGV
gru 30 19:22:38 kavelachowo systemd[2128]: xdg-desktop-portal-gnome.service: Failed with result 'core-dump'.
gru 30 19:22:38 kavelachowo .xdg-desktop-po[3143]: Backend call failed: Message recipient disconnected from message bus without replying
gru 30 19:22:38 kavelachowo systemd[1]: systemd-coredump@36-494295-0.service: Deactivated successfully.
```
If I disable avahi the crash is similar, but at the top it says that avahi service could not be found. Installing avahi didn't fix the issue though.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05pre730005.6d97d419e5a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
## Notify maintainers

@bobby285271 @jtojnar @amaxine

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369463
