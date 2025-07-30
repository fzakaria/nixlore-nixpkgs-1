From: "nferhat" <nferhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome: download view on non-NixOS Linux causes crash
Date: Wed, 30 Jul 2025 21:20:51 +0000
Message-ID: <413500.c3137860601@nixpkgs.nixlore.dev>
In-Reply-To: <413500@nixpkgs.nixlore.dev>
References: <413500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413500#issuecomment-3137860601
X-GitHub-Login: nferhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm it happens with other GTK-based applications. Example here from [fht-share-picker](https://github.com/nferhat/fht-share-picker)

Stacktrace
```
Jul 30 22:15:13 basement fht-compositor[10742]: 2025-07-30T21:15:13.719041Z ERROR g_settings_schema_source_lookup: assertion 'source != NULL' failed
Jul 30 22:15:13 basement fht-compositor[10742]: 2025-07-30T21:15:13.719093Z  WARN Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
Jul 30 22:15:13 basement fht-compositor[10742]: thread 'main' has overflowed its stack
Jul 30 22:15:13 basement fht-compositor[10742]: fatal runtime error: stack overflow
Jul 30 22:15:13 basement systemd-coredump[11403]: [🡕] Process 10742 (fht-share-picke) of user 1000 dumped core.

                                                  Module /nix/store/5k6s43z3pzfyyw1w47j8cnnb6x27di1k-fht-share-picker-unknown/bin/fht-share-picker without build-id.
                                                  Module libkeyutils.so.1 without build-id.
                                                  Module libkrb5support.so.0 without build-id.
                                                  Module libcom_err.so.3 without build-id.
                                                  Module libk5crypto.so.3 without build-id.
                                                  Module libkrb5.so.3 without build-id.
                                                  Module libunistring.so.5 without build-id.
                                                  Module libstdc++.so.6 without build-id.
                                                  Module libbrotlicommon.so.1 without build-id.
                                                  Module libXdmcp.so.6 without build-id.
                                                  Module libXau.so.6 without build-id.
                                                  Module libcap.so.2 without build-id.
                                                  Module libgssapi_krb5.so.2 without build-id.
                                                  Module libpsl.so.5 without build-id.
                                                  Module libssh2.so.1 without build-id.
                                                  Module libidn2.so.0 without build-id.
                                                  Module libnghttp2.so.14 without build-id.
                                                  Module libdatrie.so.1 without build-id.
                                                  Module libsharpyuv.so.0 without build-id.
                                                  Module libwebp.so.7 without build-id.
                                                  Module liblzma.so.5 without build-id.
                                                  Module libLerc.so.4 without build-id.
                                                  Module libdeflate.so.0 without build-id.
                                                  Module libjson-glib-1.0.so.0 without build-id.
                                                  Module libexpat.so.1 without build-id.
                                                  Module libbrotlidec.so.1 without build-id.
                                                  Module libbz2.so.1 without build-id.
                                                  Module libxcb-shm.so.0 without build-id.
                                                  Module libxcb-render.so.0 without build-id.
                                                  Module libxcb.so.1 without build-id.
                                                  Module libXrender.so.1 without build-id.
                                                  Module libgraphite2.so.3 without build-id.
                                                  Module libfreetype.so.6 without build-id.
                                                  Module libzstd.so.1 without build-id.
                                                  Module libyaml-0.so.2 without build-id.
                                                  Module libxml2.so.2 without build-id.
                                                  Module libxmlb.so.2 without build-id.
                                                  Module libthai.so.0 without build-id.
                                                  Module libpcre2-8.so.0 without build-id.
                                                  Module libffi.so.8 without build-id.
                                                  Module libselinux.so.1 without build-id.
                                                  Module libz.so.1 without build-id.
                                                  Module libXinerama.so.1 without build-id.
                                                  Module libXrandr.so.2 without build-id.
                                                  Module libXfixes.so.3 without build-id.
                                                  Module libXdamage.so.1 without build-id.
                                                  Module libXcursor.so.1 without build-id.
                                                  Module libXext.so.6 without build-id.
                                                  Module libxkbcommon.so.0 without build-id.
                                                  Module libjpeg.so.62 without build-id.
                                                  Module libtiff.so.6 without build-id.
                                                  Module libpng16.so.16 without build-id.
                                                  Module libvulkan.so.1 without build-id.
                                                  Module libtinysparql-3.0.so.0 without build-id.
                                                  Module libpangoft2-1.0.so.0 without build-id.
                                                  Module libX11.so.6 without build-id.
                                                  Module libXi.so.6 without build-id.
                                                  Module libepoxy.so.0 without build-id.
                                                  Module libfontconfig.so.1 without build-id.
                                                  Module libharfbuzz-subset.so.0 without build-id.
                                                  Module libharfbuzz.so.0 without build-id.
                                                  Module libpangocairo-1.0.so.0 without build-id.
                                                  Module libappstream.so.5 without build-id.
                                                  Module libgraphene-1.0.so.0 without build-id.
                                                  Module libpango-1.0.so.0 without build-id.
                                                  Module libfribidi.so.0 without build-id.
                                                  Module libgcc_s.so.1 without build-id.
                                                  Stack trace of thread 10742:
                                                  #0  0x00007f81b5499d1c __pthread_kill_implementation (libc.so.6 + 0x99d1c)
                                                  #1  0x00007f81b5441406 raise (libc.so.6 + 0x41406)
                                                  #2  0x00007f81b542893a abort (libc.so.6 + 0x2893a)
                                                  #3  0x0000562547d0d7aa _ZN3std3sys3pal4unix14abort_internal17h7f922767e81fa52cE (/nix/store/5k6s43z3pzfyyw1w47j8cnnb6x27di1k-fht-share-picker-unknown/bin/fht-share-picker + 0x8c7aa)
                                                  #4  0x0000562547d2e09e _ZN3std3sys3pal4unix14stack_overflow3imp14signal_handler17h1f419d2c6cb8db16E.llvm.18021593140882497897 (/nix/store/5k6s43z3pzfyyw1w47j8cnnb6x27di1k-fht-share-picker-unknown/b>
                                                  #5  0x00007f81b54414b0 __restore_rt (libc.so.6 + 0x414b0)
                                                  #6  0x00007f81b5dc27e8 ensure_valid_themes.constprop.0 (libgtk-4.so.1 + 0x1c27e8)
                                                  #7  0x00007f81b5dc4134 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4134)
                                                  #8  0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #9  0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #10 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #11 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #12 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #13 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #14 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #15 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #16 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #17 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #18 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #19 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #20 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #21 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #22 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #23 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #24 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #25 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #26 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #27 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #28 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #29 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #30 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #31 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #32 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #33 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #34 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #35 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #36 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #37 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #38 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #39 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #40 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #41 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #42 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #43 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #44 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #45 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #46 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #47 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #48 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #49 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #50 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #51 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #52 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #53 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #54 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #55 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #56 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #57 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #58 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #59 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #60 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #61 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #62 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                  #63 0x00007f81b5dc4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)

                                                  Stack trace of thread 10743:
                                                  #0  0x00007f81b5519a5d syscall (libc.so.6 + 0x119a5d)
                                                  #1  0x00007f81b5b35740 g_cond_wait (libglib-2.0.so.0 + 0x95740)
                                                  #2  0x00007f81b5ac97eb g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297eb)
                                                  #3  0x00007f81b5b36130 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x96130)
                                                  #4  0x00007f81b5b35e59 g_thread_proxy (libglib-2.0.so.0 + 0x95e59)
                                                  #5  0x00007f81b5497ea3 start_thread (libc.so.6 + 0x97ea3)
                                                  #6  0x00007f81b551bdfc __clone3 (libc.so.6 + 0x11bdfc)

                                                  Stack trace of thread 10744:
                                                  #0  0x00007f81b550de4e ppoll (libc.so.6 + 0x10de4e)
                                                  #1  0x00007f81b5b03c4b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63c4b)
                                                  #2  0x00007f81b5b0437c g_main_context_iteration (libglib-2.0.so.0 + 0x6437c)
                                                  #3  0x00007f81b5b043d1 glib_worker_main (libglib-2.0.so.0 + 0x643d1)
                                                  #4  0x00007f81b5b35e59 g_thread_proxy (libglib-2.0.so.0 + 0x95e59)
                                                  #5  0x00007f81b5497ea3 start_thread (libc.so.6 + 0x97ea3)
                                                  #6  0x00007f81b551bdfc __clone3 (libc.so.6 + 0x11bdfc)

                                                  Stack trace of thread 10745:
                                                  #0  0x00007f81b550de4e ppoll (libc.so.6 + 0x10de4e)
                                                  #1  0x00007f81b5b03c4b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63c4b)
                                                  #2  0x00007f81b5b045c7 g_main_loop_run (libglib-2.0.so.0 + 0x645c7)
                                                  #3  0x00007f81b5936aa6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x136aa6)
                                                  #4  0x00007f81b5b35e59 g_thread_proxy (libglib-2.0.so.0 + 0x95e59)
                                                  #5  0x00007f81b5497ea3 start_thread (libc.so.6 + 0x97ea3)
                                                  #6  0x00007f81b551bdfc __clone3 (libc.so.6 + 0x11bdfc)

                                                  Stack trace of thread 10746:
                                                  #0  0x00007f81b5519a5d syscall (libc.so.6 + 0x119a5d)
                                                  #1  0x00007f81b5b35740 g_cond_wait (libglib-2.0.so.0 + 0x95740)
                                                  #2  0x00007f81b5ac97eb g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297eb)
                                                  #3  0x00007f81b5ac9ca7 g_async_queue_pop (libglib-2.0.so.0 + 0x29ca7)
                                                  #4  0x00007f81b570a231 fc_thread_func (libpangoft2-1.0.so.0 + 0xe231)
                                                  #5  0x00007f81b5b35e59 g_thread_proxy (libglib-2.0.so.0 + 0x95e59)
                                                  #6  0x00007f81b5497ea3 start_thread (libc.so.6 + 0x97ea3)
                                                  #7  0x00007f81b551bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                                  ELF object binary architecture: AMD x86-64
Jul 30 22:15:13 basement fht-compositor[2382]: 2025-07-30T21:15:13.997167Z  WARN fht_compositor::portals::screencast: fht-share-picker exited unsuccessfully code=None
```
