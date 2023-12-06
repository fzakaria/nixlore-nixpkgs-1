From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add MATE System Monitor applet (mate-multiload-applet) to panel
Date: Wed, 06 Dec 2023 04:50:10 +0000
Message-ID: <271315.c1842081244@nixpkgs.nixlore.dev>
In-Reply-To: <271315@nixpkgs.nixlore.dev>
References: <271315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271315#issuecomment-1842081244
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[chalice:~]$ coredumpctl gdb
           PID: 3276 (.mate-multiload)
           UID: 1000 (ashley)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Tue 2023-12-05 20:49:04 PST (28s ago)
  Command Line: /nix/store/cmc25fcm6f49bwq54mgc09c193wwki27-mate-applets-1.26.1/libexec/mate-multiload-applet
    Executable: /nix/store/cmc25fcm6f49bwq54mgc09c193wwki27-mate-applets-1.26.1/libexec/.mate-multiload-applet-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/dbus.service
          Unit: user@1000.service
     User Unit: dbus.service
         Slice: user-1000.slice
     Owner UID: 1000 (ashley)
       Boot ID: 135257637edd460ebb616bda0bdba820
    Machine ID: 786c466eec46423e991164932e314e71
      Hostname: chalice
       Storage: /var/lib/systemd/coredump/core.\x2emate-multiload.1000.135257637edd460ebb616bda0bdba820.3276.1701838144000000.zst (present)
  Size on Disk: 1.0M
       Message: Process 3276 (.mate-multiload) of user 1000 dumped core.
                
                Module libdconfsettings.so without build-id.
                Module libcap.so.2 without build-id.
                Module libsystemd.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libpcre.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libxml2.so.2 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libdbus-1.so.3 without build-id.
                Module libatspi.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtracker-sparql-3.0.so.0 without build-id.
                Module libatk-bridge-2.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libgtop-2.0.so.11 without build-id.
                Module libatk-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libmate-panel-applet-4.so.1 without build-id.
                Module .mate-multiload-applet-wrapped without build-id.
                Stack trace of thread 3276:
                #0  0x00007fa0e6412ec7 g_log_structured_array (libglib-2.0.so.0 + 0x65ec7)
                #1  0x00007fa0e641331e g_log_default_handler (libglib-2.0.so.0 + 0x6631e)
                #2  0x00007fa0e6413588 g_logv (libglib-2.0.so.0 + 0x66588)
                #3  0x00007fa0e641383f g_log (libglib-2.0.so.0 + 0x6683f)
                #4  0x00007fa0e665925f g_settings_set_property (libgio-2.0.so.0 + 0x10025f)
                #5  0x00007fa0e65128ad object_set_property (libgobject-2.0.so.0 + 0x1c8ad)
                #6  0x00007fa0e6513188 g_object_new_internal (libgobject-2.0.so.0 + 0x1d188)
                #7  0x00007fa0e6514db3 g_object_new_valist (libgobject-2.0.so.0 + 0x1edb3)
                #8  0x00007fa0e6515409 g_object_new (libgobject-2.0.so.0 + 0x1f409)
                #9  0x0000000000407fb1 multiload_factory (.mate-multiload-applet-wrapped + 0x7fb1)
                #10 0x00007fa0e73c721f mate_panel_applet_marshal_BOOLEAN__STRING (libmate-panel-applet-4.so.1 + 0x821f)
                #11 0x00007fa0e650d4f0 g_closure_invoke (libgobject-2.0.so.0 + 0x174f0)
                #12 0x00007fa0e73c7dc8 mate_panel_applet_setup (libmate-panel-applet-4.so.1 + 0x8dc8)
                #13 0x00007fa0e650d6e9 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x176e9)
                #14 0x00007fa0e6521d14 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bd14)
                #15 0x00007fa0e6527aea g_signal_emit_by_name (libgobject-2.0.so.0 + 0x31aea)
                #16 0x00007fa0e6e0e7f3 gtk_plug_filter_func (libgtk-3.so.0 + 0x40e7f3)
                #17 0x00007fa0e7349e5f gdk_event_apply_filters (libgdk-3.so.0 + 0x97e5f)
                #18 0x00007fa0e734a181 _gdk_x11_display_queue_events (libgdk-3.so.0 + 0x98181)
                #19 0x00007fa0e72ed3d0 gdk_display_get_event (libgdk-3.so.0 + 0x3b3d0)
                #20 0x00007fa0e7349ef2 gdk_event_source_dispatch (libgdk-3.so.0 + 0x97ef2)
                #21 0x00007fa0e64080d7 g_main_dispatch (libglib-2.0.so.0 + 0x5b0d7)
                #22 0x00007fa0e640aff7 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5dff7)
                #23 0x00007fa0e640b7ef g_main_loop_run (libglib-2.0.so.0 + 0x5e7ef)
                #24 0x00007fa0e6c06425 gtk_main (libgtk-3.so.0 + 0x206425)
                #25 0x00007fa0e73c9095 _mate_panel_applet_factory_main_internal (libmate-panel-applet-4.so.1 + 0xa095)
                #26 0x0000000000404ac5 main (.mate-multiload-applet-wrapped + 0x4ac5)
                #27 0x00007fa0e610cfce __libc_start_call_main (libc.so.6 + 0x27fce)
                #28 0x00007fa0e610d089 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28089)
                #29 0x0000000000404b25 _start (.mate-multiload-applet-wrapped + 0x4b25)
                
                Stack trace of thread 3298:
                #0  0x00007fa0e61e4d8f __poll (libc.so.6 + 0xffd8f)
                #1  0x00007fa0e640af97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                #2  0x00007fa0e640b5cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                #3  0x00007fa0e640b611 glib_worker_main (libglib-2.0.so.0 + 0x5e611)
                #4  0x00007fa0e6437c6d g_thread_proxy (libglib-2.0.so.0 + 0x8ac6d)
                #5  0x00007fa0e6170084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007fa0e61f260c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3296:
                #0  0x00007fa0e61f063d syscall (libc.so.6 + 0x10b63d)
                #1  0x00007fa0e6465450 g_cond_wait (libglib-2.0.so.0 + 0xb8450)
                #2  0x00007fa0e63d514b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2814b)
                #3  0x00007fa0e64382b2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8b2b2)
                #4  0x00007fa0e6437c6d g_thread_proxy (libglib-2.0.so.0 + 0x8ac6d)
                #5  0x00007fa0e6170084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007fa0e61f260c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3303:
                #0  0x00007fa0e61f063d syscall (libc.so.6 + 0x10b63d)
                #1  0x00007fa0e64655fc g_cond_wait_until (libglib-2.0.so.0 + 0xb85fc)
                #2  0x00007fa0e63d5121 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28121)
                #3  0x00007fa0e6438612 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8b612)
                #4  0x00007fa0e6437c6d g_thread_proxy (libglib-2.0.so.0 + 0x8ac6d)
                #5  0x00007fa0e6170084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007fa0e61f260c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3306:
                #0  0x00007fa0e61e4d8f __poll (libc.so.6 + 0xffd8f)
                #1  0x00007fa0e640af97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                #2  0x00007fa0e640b7ef g_main_loop_run (libglib-2.0.so.0 + 0x5e7ef)
                #3  0x00007fa0e667e586 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x125586)
                #4  0x00007fa0e6437c6d g_thread_proxy (libglib-2.0.so.0 + 0x8ac6d)
                #5  0x00007fa0e6170084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007fa0e61f260c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3336:
                #0  0x00007fa0e61e4d8f __poll (libc.so.6 + 0xffd8f)
                #1  0x00007fa0e640af97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                #2  0x00007fa0e640b5cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                #3  0x00007fa0e502589d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb89d)
                #4  0x00007fa0e6437c6d g_thread_proxy (libglib-2.0.so.0 + 0x8ac6d)
                #5  0x00007fa0e6170084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007fa0e61f260c __clone3 (libc.so.6 + 0x10d60c)
                ELF object binary architecture: AMD x86-64

Failed to invoke gdb: No such file or directory
```
