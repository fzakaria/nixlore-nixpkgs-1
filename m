From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser segfaults when saving an image on wayland
Date: Sat, 27 Apr 2024 00:18:26 +0000
Message-ID: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
tor-browser segfaults when saving an image on wayland

### Steps To Reproduce
Steps to reproduce the behavior:
1. View any image such as https://en.wikipedia.org/wiki/File:Watts_%E2%80%93_After_the_Deluge.jpg
2. Right click and save as
3. tor-browser crashes

### Expected behavior
desktop environment save dialog appears

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Git bisected to https://github.com/NixOS/nixpkgs/pull/260871

Command line gnome wayland:
```
❯ tor-browser

(Tor Browser:3064): Gdk-WARNING **: 23:46:08.363: Native Windows taller than 65535 pixels are not supported

(Tor Browser:3064): Gdk-CRITICAL **: 23:46:08.445: ../gdk/wayland/gdkdisplay-wayland.c:1353: Truncating shared memory file failed: Invalid argument
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
fish: Job 1, 'tor-browser' terminated by signal SIGSEGV (Address boundary error)
```
Full segfault gnome wayland collapsed
PID: 3064 (firefox)
           UID: 1000 (acer)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Fri 2024-04-26 19:46:08 EDT (44s ago)
  Command Line: /nix/store/6d0v9k9hz7030kcfhfvxhzia0gxp6qvn-tor-browser-13.0.14/share/tor-browser/firefox
    Executable: /nix/store/6d0v9k9hz7030kcfhfvxhzia0gxp6qvn-tor-browser-13.0.14/share/tor-browser/firefox
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-dbus\x2d:1.1\x2dorg.gnome.Console.slice/vte-spawn-fa3fa3a1-2b86-44a7-a90a-169a1f399620.scope
          Unit: user@1000.service
     User Unit: vte-spawn-fa3fa3a1-2b86-44a7-a90a-169a1f399620.scope
         Slice: user-1000.slice
     Owner UID: 1000 (acer)
       Boot ID: be76a2c010e94eb682b947ac849958fd
    Machine ID: 6deab2ad2c1d4662a2f733ab33785cd2
      Hostname: acer
       Storage: /var/lib/systemd/coredump/core.firefox.1000.be76a2c010e94eb682b947ac849958fd.3064.1714175168000000.zst (present)
  Size on Disk: 33.6M
       Message: Process 3064 (firefox) of user 1000 dumped core.

                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.12 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libpulse.so.0 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libncursesw.so.6 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_nouveau.so.2 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libdrm_radeon.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-dri2.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libGL.so without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libEGL.so without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module librsvg-2.so.2 without build-id.
                Module libpixbufloader-svg.so without build-id.
                Module libdconfsettings.so without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libdbus-glib-1.so.2 without build-id.
                Module libasound.so.2 without build-id.
                Module libcap.so.2 without build-id.
                Module libsystemd.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libxml2.so.2 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtracker-sparql-3.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Stack trace of thread 3064:
                #0  0x00007f241d5bfefc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                #1  0x00007f241d56fe86 raise (libc.so.6 + 0x3fe86)
                #2  0x00007f2416025341 n/a (libxul.so + 0x4625341)
                #3  0x00007f241690946a n/a (libxul.so + 0x4f0946a)
                #4  0x00007f241d56ff30 __restore_rt (libc.so.6 + 0x3ff30)
                #5  0x00007f241b39f820 wl_proxy_get_version (libwayland-client.so.0 + 0x8820)
                #6  0x00007f241c70d1fc _gdk_wayland_display_create_shm_surface (libgdk-3.so.0 + 0x731fc)
                #7  0x00007f241c7186c4 gdk_wayland_window_ensure_cairo_surface.isra.0 (libgdk-3.so.0 + 0x7e6c4)
                #8  0x00007f241c71876d gdk_window_impl_wayland_begin_paint (libgdk-3.so.0 + 0x7e76d)
                #9  0x00007f241c6f4e4d gdk_window_begin_paint_internal (libgdk-3.so.0 + 0x5ae4d)
                #10 0x00007f241c6f539a gdk_window_begin_draw_frame (libgdk-3.so.0 + 0x5b39a)
                #11 0x00007f241c1668eb gtk_widget_render (libgtk-3.so.0 + 0x3668eb)
                #12 0x00007f241c0079ef gtk_main_do_event (libgtk-3.so.0 + 0x2079ef)
                #13 0x00007f241c6d9725 _gdk_event_emit (libgdk-3.so.0 + 0x3f725)
                #14 0x00007f241c6e8539 _gdk_window_process_updates_recurse_helper (libgdk-3.so.0 + 0x4e539)
                #15 0x00007f241c6ea146 gdk_window_process_updates_internal (libgdk-3.so.0 + 0x50146)
                #16 0x00007f241c6ea347 gdk_window_process_updates_with_mode (libgdk-3.so.0 + 0x50347)
                #17 0x00007f241d218661 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x17661)
                #18 0x00007f241d22cd3c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bd3c)
                #19 0x00007f241d232962 g_signal_emit_valist (libgobject-2.0.so.0 + 0x31962)
                #20 0x00007f241d232a0f g_signal_emit (libgobject-2.0.so.0 + 0x31a0f)
                #21 0x00007f241c6e293f gdk_frame_clock_paint_idle (libgdk-3.so.0 + 0x4893f)
                #22 0x00007f241c6ceb17 gdk_threads_dispatch (libgdk-3.so.0 + 0x34b17)
                #23 0x00007f241bd1643a g_timeout_dispatch (libglib-2.0.so.0 + 0x5e43a)
                #24 0x00007f241bd12629 g_main_dispatch (libglib-2.0.so.0 + 0x5a629)
                #25 0x00007f241bd15797 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5d797)
                #26 0x00007f241bd15d8c g_main_context_iteration (libglib-2.0.so.0 + 0x5dd8c)
                #27 0x00007f2414f11f76 n/a (libxul.so + 0x3511f76)
                #28 0x00007f2414e89add n/a (libxul.so + 0x3489add)
                #29 0x00007f2414e89caa n/a (libxul.so + 0x3489caa)
                #30 0x00007f24126dfeea n/a (libxul.so + 0xcdfeea)
                #31 0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #32 0x00007f2412d09a47 n/a (libxul.so + 0x1309a47)
                #33 0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #34 0x00007f2414e898e6 n/a (libxul.so + 0x34898e6)
                #35 0x00007f2415f77001 n/a (libxul.so + 0x4577001)
                #36 0x00007f2416035700 n/a (libxul.so + 0x4635700)
                #37 0x00007f2416035e86 n/a (libxul.so + 0x4635e86)
                #38 0x00007f241603622b n/a (libxul.so + 0x463622b)
                #39 0x00005647967e337f n/a (firefox + 0xe37f)
                #40 0x00007f241d55a10e __libc_start_call_main (libc.so.6 + 0x2a10e)
                #41 0x00007f241d55a1c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                #42 0x00005647967e2e3a _start (firefox + 0xde3a)

                Stack trace of thread 3222:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f2417516e8a n/a (libxul.so + 0x5b16e8a)
                #5  0x00007f24175144f2 n/a (libxul.so + 0x5b144f2)
                #6  0x00007f2417512a15 n/a (libxul.so + 0x5b12a15)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3072:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2416d689f4 n/a (libxul.so + 0x53689f4)
                #4  0x00007f2416d6dcb4 n/a (libxul.so + 0x536dcb4)
                #5  0x00007f2416d6bd68 n/a (libxul.so + 0x536bd68)
                #6  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #7  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #8  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3195:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3146:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3336:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3574:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241bd6fecc g_cond_wait_until (libglib-2.0.so.0 + 0xb7ecc)
                #2  0x00007f241bce0003 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28003)
                #3  0x00007f241bd42f0a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8af0a)
                #4  0x00007f241bd4254d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3532:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f241762ec82 n/a (libxul.so + 0x5c2ec82)
                #6  0x00007f241762eb01 n/a (libxul.so + 0x5c2eb01)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3369:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c526 n/a (libxul.so + 0xa9c526)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3531:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f2417638bab n/a (libxul.so + 0x5c38bab)
                #6  0x00007f2417632060 n/a (libxul.so + 0x5c32060)
                #7  0x00007f2417631e58 n/a (libxul.so + 0x5c31e58)
                #8  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #9  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #10 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3198:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c526 n/a (libxul.so + 0xa9c526)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3220:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f2417638bab n/a (libxul.so + 0x5c38bab)
                #6  0x00007f2417632060 n/a (libxul.so + 0x5c32060)
                #7  0x00007f2417631e58 n/a (libxul.so + 0x5c31e58)
                #8  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #9  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #10 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3522:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f241748ddd9 n/a (libxul.so + 0x5a8ddd9)
                #3  0x00007f241748dbcd n/a (libxul.so + 0x5a8dbcd)
                #4  0x00007f241748daff n/a (libxul.so + 0x5a8daff)
                #5  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #6  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #7  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3197:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3167:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3425:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3169:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3217:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c526 n/a (libxul.so + 0xa9c526)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3533:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f2417516e8a n/a (libxul.so + 0x5b16e8a)
                #5  0x00007f24175144f2 n/a (libxul.so + 0x5b144f2)
                #6  0x00007f2417512a15 n/a (libxul.so + 0x5b12a15)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3152:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c493 n/a (libxul.so + 0xa9c493)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3084:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f2412a6642b n/a (libxul.so + 0x106642b)
                #4  0x00007f2412a65e8f n/a (libxul.so + 0x1065e8f)
                #5  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #6  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #7  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3283:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c526 n/a (libxul.so + 0xa9c526)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3554:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c493 n/a (libxul.so + 0xa9c493)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3221:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f241762ec82 n/a (libxul.so + 0x5c2ec82)
                #6  0x00007f241762eb01 n/a (libxul.so + 0x5c2eb01)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3335:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3578:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241bd6fecc g_cond_wait_until (libglib-2.0.so.0 + 0xb7ecc)
                #2  0x00007f241bce0003 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28003)
                #3  0x00007f241bd42f0a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8af0a)
                #4  0x00007f241bd4254d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3162:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3580:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241bd6fecc g_cond_wait_until (libglib-2.0.so.0 + 0xb7ecc)
                #2  0x00007f241bce0003 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28003)
                #3  0x00007f241bd42f0a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8af0a)
                #4  0x00007f241bd4254d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3569:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f241748ddd9 n/a (libxul.so + 0x5a8ddd9)
                #3  0x00007f241748dbcd n/a (libxul.so + 0x5a8dbcd)
                #4  0x00007f241748daff n/a (libxul.so + 0x5a8daff)
                #5  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #6  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #7  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3571:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f241762ec82 n/a (libxul.so + 0x5c2ec82)
                #6  0x00007f241762eb01 n/a (libxul.so + 0x5c2eb01)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3530:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f241748ddd9 n/a (libxul.so + 0x5a8ddd9)
                #3  0x00007f241748dbcd n/a (libxul.so + 0x5a8dbcd)
                #4  0x00007f241748daff n/a (libxul.so + 0x5a8daff)
                #5  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #6  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #7  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3529:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f2417516e8a n/a (libxul.so + 0x5b16e8a)
                #5  0x00007f24175144f2 n/a (libxul.so + 0x5b144f2)
                #6  0x00007f2417512a15 n/a (libxul.so + 0x5b12a15)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3523:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f2417638bab n/a (libxul.so + 0x5c38bab)
                #6  0x00007f2417632060 n/a (libxul.so + 0x5c32060)
                #7  0x00007f2417631e58 n/a (libxul.so + 0x5c31e58)
                #8  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #9  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #10 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3507:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c493 n/a (libxul.so + 0xa9c493)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3525:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f2417516e8a n/a (libxul.so + 0x5b16e8a)
                #5  0x00007f24175144f2 n/a (libxul.so + 0x5b144f2)
                #6  0x00007f2417512a15 n/a (libxul.so + 0x5b12a15)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3528:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f241762ec82 n/a (libxul.so + 0x5c2ec82)
                #6  0x00007f241762eb01 n/a (libxul.so + 0x5c2eb01)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3524:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f241762ec82 n/a (libxul.so + 0x5c2ec82)
                #6  0x00007f241762eb01 n/a (libxul.so + 0x5c2eb01)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3526:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f241748ddd9 n/a (libxul.so + 0x5a8ddd9)
                #3  0x00007f241748dbcd n/a (libxul.so + 0x5a8dbcd)
                #4  0x00007f241748daff n/a (libxul.so + 0x5a8daff)
                #5  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #6  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #7  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3389:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3343:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417119b94 n/a (libxul.so + 0x5719b94)
                #2  0x00007f2416da341d n/a (libxul.so + 0x53a341d)
                #3  0x00007f2416da2edf n/a (libxul.so + 0x53a2edf)
                #4  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3235:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000564796833691 _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (firefox + 0x5e691)
                #3  0x00007f24126e530b n/a (libxul.so + 0xce530b)
                #4  0x00007f24126e02e7 n/a (libxul.so + 0xce02e7)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a097 n/a (libxul.so + 0x130a097)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3467:
                #0  0x00007f241d63c007 recvmsg (libc.so.6 + 0x10c007)
                #1  0x00007f241249d8a4 n/a (libxul.so + 0xa9d8a4)
                #2  0x00007f241249c493 n/a (libxul.so + 0xa9c493)
                #3  0x00007f2412cc39e7 n/a (libxul.so + 0x12c39e7)
                #4  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #5  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3204:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2416a06ed4 n/a (libxul.so + 0x5006ed4)
                #2  0x00007f2416a24955 n/a (libxul.so + 0x5024955)
                #3  0x00007f2416a24844 n/a (libxul.so + 0x5024844)
                #4  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3164:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f2412425682 n/a (libxul.so + 0xa25682)
                #3  0x00007f24124253f9 n/a (libxul.so + 0xa253f9)
                #4  0x00007f241705ae6b n/a (libxul.so + 0x565ae6b)
                #5  0x00007f241705bb29 n/a (libxul.so + 0x565bb29)
                #6  0x00007f24171fec3f n/a (libxul.so + 0x57fec3f)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3206:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2416a06ed4 n/a (libxul.so + 0x5006ed4)
                #2  0x00007f2416a2492c n/a (libxul.so + 0x502492c)
                #3  0x00007f2416a24844 n/a (libxul.so + 0x5024844)
                #4  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3174:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00007f24047175a9 cnd_wait (crocus_dri.so + 0x1175a9)
                #3  0x00007f24046f799b util_queue_thread_func (crocus_dri.so + 0xf799b)
                #4  0x00007f24047174e7 impl_thrd_routine (crocus_dri.so + 0x1174e7)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3175:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3176:
                #0  0x00007f241d62c60f __poll (libc.so.6 + 0xfc60f)
                #1  0x00007f2416942aad n/a (libxul.so + 0x4f42aad)
                #2  0x00007f2416941f49 n/a (libxul.so + 0x4f41f49)
                #3  0x00007f24160bee3a n/a (libxul.so + 0x46bee3a)
                #4  0x00000c02161e5bd5 n/a (n/a + 0x0)
                #5  0x00000c02161e9d3f n/a (n/a + 0x0)
                #6  0x00000c02161e2095 n/a (n/a + 0x0)
                #7  0x00000c02161acc10 n/a (n/a + 0x0)
                #8  0x00000c02161a24e9 n/a (n/a + 0x0)
                #9  0x00007f241677d877 n/a (libxul.so + 0x4d7d877)
                #10 0x00007f241694dbfd n/a (libxul.so + 0x4f4dbfd)
                #11 0x00007f241694e10b n/a (libxul.so + 0x4f4e10b)
                #12 0x00007f241694e5c1 n/a (libxul.so + 0x4f4e5c1)
                #13 0x00007f24161371ea n/a (libxul.so + 0x47371ea)
                #14 0x00007f241694e260 n/a (libxul.so + 0x4f4e260)
                #15 0x00007f241694e5c1 n/a (libxul.so + 0x4f4e5c1)
                #16 0x00007f241613cc76 n/a (libxul.so + 0x473cc76)
                #17 0x00007f2413daab97 n/a (libxul.so + 0x23aab97)
                #18 0x00007f24134e65ff n/a (libxul.so + 0x1ae65ff)
                #19 0x00007f24134e6459 n/a (libxul.so + 0x1ae6459)
                #20 0x00007f2414b904eb n/a (libxul.so + 0x31904eb)
                #21 0x00007f2414b938c2 n/a (libxul.so + 0x31938c2)
                #22 0x00007f24126d8809 n/a (libxul.so + 0xcd8809)
                #23 0x00007f24126d7e36 n/a (libxul.so + 0xcd7e36)
                #24 0x00007f2414b9b0e6 n/a (libxul.so + 0x319b0e6)
                #25 0x00007f2414b938c2 n/a (libxul.so + 0x31938c2)
                #26 0x00007f24126e02e7 n/a (libxul.so + 0xce02e7)
                #27 0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #28 0x00007f2414b8c334 n/a (libxul.so + 0x318c334)
                #29 0x00007f2414b7fa53 n/a (libxul.so + 0x317fa53)
                #30 0x00007f24126e02e7 n/a (libxul.so + 0xce02e7)
                #31 0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #32 0x00007f2412d0a097 n/a (libxul.so + 0x130a097)
                #33 0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #34 0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #35 0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #36 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #37 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3177:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3165:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f2412425682 n/a (libxul.so + 0xa25682)
                #3  0x00007f24124253f9 n/a (libxul.so + 0xa253f9)
                #4  0x00007f241705ae6b n/a (libxul.so + 0x565ae6b)
                #5  0x00007f241705bb29 n/a (libxul.so + 0x565bb29)
                #6  0x00007f24171fec3f n/a (libxul.so + 0x57fec3f)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3166:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f2412425682 n/a (libxul.so + 0xa25682)
                #3  0x00007f24124253f9 n/a (libxul.so + 0xa253f9)
                #4  0x00007f241705ae6b n/a (libxul.so + 0x565ae6b)
                #5  0x00007f241705bb29 n/a (libxul.so + 0x565bb29)
                #6  0x00007f24171fec3f n/a (libxul.so + 0x57fec3f)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3205:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2416a06ed4 n/a (libxul.so + 0x5006ed4)
                #2  0x00007f2416a2580c n/a (libxul.so + 0x502580c)
                #3  0x00007f2416a25684 n/a (libxul.so + 0x5025684)
                #4  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #5  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #6  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3163:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f2417126ab1 n/a (libxul.so + 0x5726ab1)
                #2  0x00007f2412425682 n/a (libxul.so + 0xa25682)
                #3  0x00007f24124253f9 n/a (libxul.so + 0xa253f9)
                #4  0x00007f241705ae6b n/a (libxul.so + 0x565ae6b)
                #5  0x00007f241705bb29 n/a (libxul.so + 0x565bb29)
                #6  0x00007f24171fec3f n/a (libxul.so + 0x57fec3f)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3157:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3158:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241bd6fd20 g_cond_wait (libglib-2.0.so.0 + 0xb7d20)
                #2  0x00007f241bce002b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2802b)
                #3  0x00007f241bce04b7 g_async_queue_pop (libglib-2.0.so.0 + 0x284b7)
                #4  0x00007f241c612113 fc_thread_func (libpangoft2-1.0.so.0 + 0xd113)
                #5  0x00007f241bd4254d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                #6  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #7  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3334:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3326:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f2414b8ca3b n/a (libxul.so + 0x318ca3b)
                #4  0x00007f2414b8c3de n/a (libxul.so + 0x318c3de)
                #5  0x00007f2414b7fa53 n/a (libxul.so + 0x317fa53)
                #6  0x00007f24126e02e7 n/a (libxul.so + 0xce02e7)
                #7  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #8  0x00007f2412d0a097 n/a (libxul.so + 0x130a097)
                #9  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #10 0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #11 0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #12 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #13 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3141:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000564796833691 _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (firefox + 0x5e691)
                #3  0x00007f24126e530b n/a (libxul.so + 0xce530b)
                #4  0x00007f24126e02e7 n/a (libxul.so + 0xce02e7)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a097 n/a (libxul.so + 0x130a097)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3354:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000564796833691 _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (firefox + 0x5e691)
                #3  0x00007f24126e530b n/a (libxul.so + 0xce530b)
                #4  0x00007f24126e02e7 n/a (libxul.so + 0xce02e7)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a097 n/a (libxul.so + 0x130a097)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3199:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd4c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                #2  0x00005647968334e7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (firefox + 0x5e4e7)
                #3  0x00007f24126d5eaa n/a (libxul.so + 0xcd5eaa)
                #4  0x00007f24126e001a n/a (libxul.so + 0xce001a)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a107 n/a (libxul.so + 0x130a107)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3570:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f2417638bab n/a (libxul.so + 0x5c38bab)
                #6  0x00007f2417632060 n/a (libxul.so + 0x5c32060)
                #7  0x00007f2417631e58 n/a (libxul.so + 0x5c31e58)
                #8  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #9  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #10 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3572:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f2417516e8a n/a (libxul.so + 0x5b16e8a)
                #5  0x00007f24175144f2 n/a (libxul.so + 0x5b144f2)
                #6  0x00007f2417512a15 n/a (libxul.so + 0x5b12a15)
                #7  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #8  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #9  0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3390:
                #0  0x00007f241d5bac5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                #1  0x00007f241d5bd7d5 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8d7d5)
                #2  0x0000564796833691 _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (firefox + 0x5e691)
                #3  0x00007f24126e530b n/a (libxul.so + 0xce530b)
                #4  0x00007f24126e02e7 n/a (libxul.so + 0xce02e7)
                #5  0x00007f24126e3b2a n/a (libxul.so + 0xce3b2a)
                #6  0x00007f2412d0a097 n/a (libxul.so + 0x130a097)
                #7  0x00007f2412cbe347 n/a (libxul.so + 0x12be347)
                #8  0x00007f24126ddbc6 n/a (libxul.so + 0xcddbc6)
                #9  0x00007f241d2ef68e n/a (libnspr4.so + 0x2b68e)
                #10 0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #11 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)

                Stack trace of thread 3527:
                #0  0x00007f241d637cfd syscall (libc.so.6 + 0x107cfd)
                #1  0x00007f241711c195 n/a (libxul.so + 0x571c195)
                #2  0x00007f2416d688b5 n/a (libxul.so + 0x53688b5)
                #3  0x00007f2417603e04 n/a (libxul.so + 0x5c03e04)
                #4  0x00007f241762fa48 n/a (libxul.so + 0x5c2fa48)
                #5  0x00007f2417638bab n/a (libxul.so + 0x5c38bab)
                #6  0x00007f2417632060 n/a (libxul.so + 0x5c32060)
                #7  0x00007f2417631e58 n/a (libxul.so + 0x5c31e58)
                #8  0x00007f24171282a6 n/a (libxul.so + 0x57282a6)
                #9  0x00007f241d5be272 start_thread (libc.so.6 + 0x8e272)
                #10 0x00007f241d639dcc __clone3 (libc.so.6 + 0x109dcc)
                ELF object binary architecture: AMD x86-64

On gnome xorg it doesn't segfault, there's no save dialog box but this appears if started via console (edit: this is actually a regression introduced with 13.0.14)
```
(Tor Browser:6397): Gdk-WARNING **: 00:06:47.679: Native Windows wider or taller than 32767 pixels are not supported

(Tor Browser:6397): Gdk-WARNING **: 00:06:47.680: Native Windows wider or taller than 32767 pixels are not supported

(Tor Browser:6397): Gdk-WARNING **: 00:06:47.992: Native Windows wider or taller than 32767 pixels are not supported

(Tor Browser:6397): Gtk-WARNING **: 00:06:48.350: infinite surface size not supported

(Tor Browser:6397): Gtk-WARNING **: 00:06:48.351: infinite surface size not supported

(Tor Browser:6397): Gtk-WARNING **: 00:06:48.363: infinite surface size not supported
```
### Notify maintainers

@felschr @panicgh @joachifm @hax404

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240425.7bb2ccd`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307095
