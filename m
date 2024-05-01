From: "marcelhas" <marcelhas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert 0.23.0: Could not load any frontend
Date: Wed, 01 May 2024 17:42:32 +0000
Message-ID: <305081.c2088825457@nixpkgs.nixlore.dev>
In-Reply-To: <305081@nixpkgs.nixlore.dev>
References: <305081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305081#issuecomment-2088825457
X-GitHub-Login: marcelhas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have relevant infos in my logs. I included the full log (including application restarts and the full stacktrace) as there are some unique messages on consecutive restarts. Note that I use systemd to run Albert.
Beware wall of text :eyes:

Hardware
```sh
OS: NixOS 24.05pre615930.572af610f615 (Uakari) x86_64
Host: Framework FRANMACP06
Kernel: 6.6.28
DE: GNOME 45.5 (Wayland)
CPU: 12th Gen Intel i7-1260P (16) @ 4.700GHz
GPU: Intel Alder Lake-P GT2 [Iris Xe Graphics]
Memory: 5757MiB / 31811MiB
```
Albert Details
```sh
albert --report
       Albert version: 0.23.0
           Build date: Jan  1 1980 00:00:00
           Qt version: 6.7.0
            Build ABI: x86_64-little_endian-lp64
   Build architecture: x86_64
     CPU architecture: x86_64
          Kernel type: linux
       Kernel version: 6.6.28
                   OS: NixOS 24.05 (Uakari)
              OS type: nixos
           OS version: 24.05
        Platform name: wayland
           Style name: fusion
     Available styles: Windows, Fusion
           Icon theme: Adwaita
                 Font: Cantarell,11,-1,5,400,0,0,0,0,0,0,0,0,0,0,1
             Language: English
               Locale: en_US
      Binary location: /nix/store/ghk55ddkcx42xd21g9z1hwid7gm98as6-albert-0.23.0/bin/.albert-wrapped
          Working dir: /home/user
            Arguments: albert --report
                $LANG: en_US.UTF-8
$QT_QPA_PLATFORMTHEME:
                $PATH: /usr/local/bin:/nix/store/cdc1x5cp829pr1a7mdcpnbvgpm0nblq1-kitty-0.34.1/bin:/nix/store/v1i37ssr5pwwgdv1cg9d7690zk2ifrm1-imagemagick-7.1.1-29/bin:/nix/store/37m5427g0szkbklyawmyj5vizrj81lqr-ncurses-6.4-dev/bin:/run/wrappers/bin:/home/user/.nix-profile/bin:/nix/profile/bin:/home/user/.local/state/nix/profile/bin:/etc/profiles/per-user/user/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/user/.zsh/plugins/zsh-nix-shell
               $SHELL: /run/current-system/sw/bin/zsh
    $XDG_SESSION_TYPE: wayland
 $XDG_CURRENT_DESKTOP: GNOME
     $DESKTOP_SESSION: gnome
 $XDG_SESSION_DESKTOP: gnome
```
Log
```sh
journalctl -b --user-unit albert.service
Mai 01 18:47:50 nixos-host systemd[3639]: Started Application Launcher.
Mai 01 18:47:50 nixos-host albert[3715]: Failed to create wl_display (No such file or directory)
Mai 01 18:47:50 nixos-host albert[3715]: qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
Mai 01 18:47:50 nixos-host albert[3715]: qt.qpa.xcb: could not connect to display
Mai 01 18:47:50 nixos-host albert[3715]: qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
Mai 01 18:47:50 nixos-host albert[3715]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Mai 01 18:47:50 nixos-host albert[3715]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
                                              
                                              Available platform plugins are: wayland, wayland-egl, vkkhrdisplay, linuxfb, vnc, eglfs, xcb, offscreen, minimal, minimalegl.
Mai 01 18:47:50 nixos-host systemd-coredump[3814]: Process 3715 (.albert-wrapped) of user 1000 dumped core.
                                                        
                                                        Module libxcb-util.so.1 without build-id.
                                                        Module libICE.so.6 without build-id.
                                                        Module libSM.so.6 without build-id.
                                                        Module libX11-xcb.so.1 without build-id.
                                                        Module libQt6OpenGL.so.6 without build-id.
                                                        Module libxcb-xkb.so.1 without build-id.
                                                        Module libxcb-shape.so.0 without build-id.
                                                        Module libxcb-render.so.0 without build-id.
                                                        Module libxcb-xfixes.so.0 without build-id.
                                                        Module libxcb-sync.so.1 without build-id.
                                                        Module libxcb-shm.so.0 without build-id.
                                                        Module libxcb-render-util.so.0 without build-id.
                                                        Module libxcb-randr.so.0 without build-id.
                                                        Module libxcb-keysyms.so.1 without build-id.
                                                        Module libxcb-image.so.0 without build-id.
                                                        Module libxcb-icccm.so.4 without build-id.
                                                        Module libxcb-cursor.so.0 without build-id.
                                                        Module libxkbcommon-x11.so.0 without build-id.
                                                        Module libQt6XcbQpa.so.6 without build-id.
                                                        Module libqxcb.so without build-id.
                                                        Module libQt6WaylandClient.so.6 without build-id.
                                                        Module libqwayland-generic.so without build-id.
                                                        Module libunistring.so.5 without build-id.
                                                        Module libselinux.so.1 without build-id.
                                                        Module libpsl.so.5 without build-id.
                                                        Module libssh2.so.1 without build-id.
                                                        Module libidn2.so.0 without build-id.
                                                        Module libnghttp2.so.14 without build-id.
                                                        Module libduktape.so.207 without build-id.
                                                        Module libXdmcp.so.6 without build-id.
                                                        Module libXau.so.6 without build-id.
                                                        Module libffi.so.8 without build-id.
                                                        Module libpxbackend-1.0.so without build-id.
                                                        Module libbrotlicommon.so.1 without build-id.
                                                        Module libkeyutils.so.1 without build-id.
                                                        Module libkrb5support.so.0 without build-id.
                                                        Module libcom_err.so.3 without build-id.
                                                        Module libk5crypto.so.3 without build-id.
                                                        Module libkrb5.so.3 without build-id.
                                                        Module libgomp.so.1 without build-id.
                                                        Module libcap.so.2 without build-id.
                                                        Module libgraphite2.so.3 without build-id.
                                                        Module libpcre2-8.so.0 without build-id.
                                                        Module libexpat.so.1 without build-id.
                                                        Module libbz2.so.1 without build-id.
                                                        Module libxcb.so.1 without build-id.
                                                        Module libproxy.so.1 without build-id.
                                                        Module libbrotlidec.so.1 without build-id.
                                                        Module libgssapi_krb5.so.2 without build-id.
                                                        Module libzstd.so.1 without build-id.
                                                        Module libpcre2-16.so.0 without build-id.
                                                        Module libb2.so.1 without build-id.
                                                        Module libdouble-conversion.so.3 without build-id.
                                                        Module libsystemd.so.0 without build-id.
                                                        Module libicudata.so.73 without build-id.
                                                        Module libicuuc.so.73 without build-id.
                                                        Module libicui18n.so.73 without build-id.
                                                        Module libGLdispatch.so.0 without build-id.
                                                        Module libz.so.1 without build-id.
                                                        Module libfreetype.so.6 without build-id.
                                                        Module libmd4c.so.0 without build-id.
                                                        Module libharfbuzz.so.0 without build-id.
                                                        Module libpng16.so.16 without build-id.
                                                        Module libQt6DBus.so.6 without build-id.
                                                        Module libfontconfig.so.1 without build-id.
                                                        Module libEGL.so.1 without build-id.
                                                        Module libxkbcommon.so.0 without build-id.
                                                        Module libXext.so.6 without build-id.
                                                        Module libX11.so.6 without build-id.
                                                        Module libQt6Sql.so.6 without build-id.
                                                        Module libQt6Network.so.6 without build-id.
                                                        Module libQt6Concurrent.so.6 without build-id.
                                                        Module libgcc_s.so.1 without build-id.
                                                        Module libstdc++.so.6 without build-id.
                                                        Module libQt6Core.so.6 without build-id.
                                                        Module libOpenGL.so.0 without build-id.
                                                        Module libGLX.so.0 without build-id.
                                                        Module libQt6Gui.so.6 without build-id.
                                                        Module libQt6Widgets.so.6 without build-id.
                                                        Module libalbert.so.0.23 without build-id.
                                                        Module .albert-wrapped without build-id.
                                                        Stack trace of thread 3715:
                                                        #0  0x00007ff920ca2efc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                                                        #1  0x00007ff920c52e86 raise (libc.so.6 + 0x3fe86)
                                                        #2  0x00007ff920c3b935 abort (libc.so.6 + 0x28935)
                                                        #3  0x00007ff9212c2c9c _Z6qAbortv (libQt6Core.so.6 + 0xc2c9c)
                                                        #4  0x00007ff92130b51e _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x10b51e)
                                                        #5  0x00007ff9212c3a93 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xc3a93)
                                                        #6  0x00007ff921b332b8 _ZL13init_platformRK7QStringS1_S1_RiPPc.cold (libQt6Gui.so.6 + 0x1332b8)
                                                        #7  0x00007ff921bcf7e2 _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv (libQt6Gui.so.6 + 0x1cf7e2)
                                                        #8  0x00007ff921bd02a0 _ZN22QGuiApplicationPrivate21createEventDispatcherEv (libQt6Gui.so.6 + 0x1d02a0)
                                                        #9  0x00007ff92138a37d _ZN23QCoreApplicationPrivate4initEv (libQt6Core.so.6 + 0x18a37d)
                                                        #10 0x00007ff921bd3eac _ZN22QGuiApplicationPrivate4initEv (libQt6Gui.so.6 + 0x1d3eac)
                                                        #11 0x00007ff92259aa99 _ZN19QApplicationPrivate4initEv (libQt6Widgets.so.6 + 0x19aa99)
                                                        #12 0x00007ff922d7fcfd main (libalbert.so.0.23 + 0x3dcfd)
                                                        #13 0x00007ff920c3d10e __libc_start_call_main (libc.so.6 + 0x2a10e)
                                                        #14 0x00007ff920c3d1c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                                                        #15 0x0000000000401045 _start (.albert-wrapped + 0x2045)
                                                        
                                                        Stack trace of thread 3791:
                                                        #0  0x00007ff920d0f60f __poll (libc.so.6 + 0xfc60f)
                                                        #1  0x00007ff9211156f7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5d6f7)
                                                        #2  0x00007ff921115d8c g_main_context_iteration (libglib-2.0.so.0 + 0x5dd8c)
                                                        #3  0x00007ff92164d8dc _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x44d8dc)
                                                        #4  0x00007ff92138ec53 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x18ec53)
                                                        #5  0x00007ff9214947e5 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2947e5)
                                                        #6  0x00007ff92098efea _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x3dfea)
                                                        #7  0x00007ff92152cde1 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x32cde1)
                                                        #8  0x00007ff920ca1272 start_thread (libc.so.6 + 0x8e272)
                                                        #9  0x00007ff920d1cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                        ELF object binary architecture: AMD x86-64
Mai 01 18:47:50 nixos-host systemd[3639]: albert.service: Main process exited, code=dumped, status=6/ABRT
Mai 01 18:47:50 nixos-host systemd[3639]: albert.service: Failed with result 'core-dump'.
Mai 01 18:47:51 nixos-host systemd[3639]: albert.service: Scheduled restart job, restart counter is at 1.
Mai 01 18:47:51 nixos-host systemd[3639]: Started Application Launcher.
Mai 01 18:47:52 nixos-host albert[4260]: 18:47:52 [crit:albert] Albert has not been terminated properly. Please check your logs and report an issue.
Mai 01 18:48:31 nixos-host albert[4260]: 18:48:31 [warn:albert] Configured frontend plugin 'widgetsboxmodel' does not exist.
Mai 01 18:48:31 nixos-host albert[4260]: 18:48:31 [fatal:default] Could not load any frontend.  --  [(null)]
Mai 01 18:48:31 nixos-host albert[4260]: virtual void QtWaylandClient::QWaylandTextInputv3::zwp_text_input_v3_leave(wl_surface*) Got leave event for surface 0x0 focused surface 0x1ff0b00
Mai 01 19:19:35 nixos-host systemd-coredump[14436]: Process 4260 (.albert-wrapped) of user 1000 dumped core.
                                                         
                                                         Module libbradient.so without build-id.
                                                         Module libpciaccess.so.0 without build-id.
                                                         Module liblzma.so.5 without build-id.
                                                         Module libncursesw.so.6 without build-id.
                                                         Module libdrm_intel.so.1 without build-id.
                                                         Module libdrm_nouveau.so.2 without build-id.
                                                         Module libdrm_amdgpu.so.1 without build-id.
                                                         Module libdrm_radeon.so.1 without build-id.
                                                         Module libsensors.so.5 without build-id.
                                                         Module libxshmfence.so.1 without build-id.
                                                         Module libxcb-sync.so.1 without build-id.
                                                         Module libxcb-present.so.0 without build-id.
                                                         Module libxcb-dri3.so.0 without build-id.
                                                         Module libdrm.so.2 without build-id.
                                                         Module libxcb-xfixes.so.0 without build-id.
                                                         Module libxcb-randr.so.0 without build-id.
                                                         Module libxcb-dri2.so.0 without build-id.
                                                         Module libX11-xcb.so.1 without build-id.
                                                         Module libQt6OpenGL.so.6 without build-id.
                                                         Module libQt6WaylandEglClientHwIntegration.so.6 without build-id.
                                                         Module libqt-plugin-wayland-egl.so without build-id.
                                                         Module libqjpeg.so without build-id.
                                                         Module libqico.so without build-id.
                                                         Module libqgif.so without build-id.
                                                         Module libqsqlite.so without build-id.
                                                         Module libQt6Svg.so.6 without build-id.
                                                         Module libqsvg.so without build-id.
                                                         Module libdconfsettings.so without build-id.
                                                         Module libdatrie.so.1 without build-id.
                                                         Module libxml2.so.2 without build-id.
                                                         Module libjson-glib-1.0.so.0 without build-id.
                                                         Module libjpeg.so.62 without build-id.
                                                         Module libxcb-shm.so.0 without build-id.
                                                         Module libxcb-render.so.0 without build-id.
                                                         Module libXrender.so.1 without build-id.
                                                         Module libthai.so.0 without build-id.
                                                         Module libXinerama.so.1 without build-id.
                                                         Module libXrandr.so.2 without build-id.
                                                         Module libXcomposite.so.1 without build-id.
                                                         Module libXdamage.so.1 without build-id.
                                                         Module libXcursor.so.1 without build-id.
                                                         Module libXfixes.so.3 without build-id.
                                                         Module libtracker-sparql-3.0.so.0 without build-id.
                                                         Module libXi.so.6 without build-id.
                                                         Module libepoxy.so.0 without build-id.
                                                         Module libfribidi.so.0 without build-id.
                                                         Module libpangoft2-1.0.so.0 without build-id.
                                                         Module libpango-1.0.so.0 without build-id.
                                                         Module libpangocairo-1.0.so.0 without build-id.
                                                         Module libqgtk3.so without build-id.
                                                         Module libxdg-shell.so without build-id.
                                                         Module libQt6WaylandClient.so.6 without build-id.
                                                         Module libqwayland-generic.so without build-id.
                                                         Module libunistring.so.5 without build-id.
                                                         Module libselinux.so.1 without build-id.
                                                         Module libpsl.so.5 without build-id.
                                                         Module libssh2.so.1 without build-id.
                                                         Module libidn2.so.0 without build-id.
                                                         Module libnghttp2.so.14 without build-id.
                                                         Module libduktape.so.207 without build-id.
                                                         Module libXdmcp.so.6 without build-id.
                                                         Module libXau.so.6 without build-id.
                                                         Module libffi.so.8 without build-id.
                                                         Module libpxbackend-1.0.so without build-id.
                                                         Module libbrotlicommon.so.1 without build-id.
                                                         Module libkeyutils.so.1 without build-id.
                                                         Module libkrb5support.so.0 without build-id.
                                                         Module libcom_err.so.3 without build-id.
                                                         Module libk5crypto.so.3 without build-id.
                                                         Module libkrb5.so.3 without build-id.
                                                         Module libgomp.so.1 without build-id.
                                                         Module libcap.so.2 without build-id.
                                                         Module libgraphite2.so.3 without build-id.
                                                         Module libpcre2-8.so.0 without build-id.
                                                         Module libexpat.so.1 without build-id.
                                                         Module libbz2.so.1 without build-id.
                                                         Module libxcb.so.1 without build-id.
                                                         Module libproxy.so.1 without build-id.
                                                         Module libbrotlidec.so.1 without build-id.
                                                         Module libgssapi_krb5.so.2 without build-id.
                                                         Module libzstd.so.1 without build-id.
                                                         Module libpcre2-16.so.0 without build-id.
                                                         Module libb2.so.1 without build-id.
                                                         Module libdouble-conversion.so.3 without build-id.
                                                         Module libsystemd.so.0 without build-id.
                                                         Module libicudata.so.73 without build-id.
                                                         Module libicuuc.so.73 without build-id.
                                                         Module libicui18n.so.73 without build-id.
                                                         Module libGLdispatch.so.0 without build-id.
                                                         Module libz.so.1 without build-id.
                                                         Module libfreetype.so.6 without build-id.
                                                         Module libmd4c.so.0 without build-id.
                                                         Module libharfbuzz.so.0 without build-id.
                                                         Module libpng16.so.16 without build-id.
                                                         Module libQt6DBus.so.6 without build-id.
                                                         Module libfontconfig.so.1 without build-id.
                                                         Module libEGL.so.1 without build-id.
                                                         Module libxkbcommon.so.0 without build-id.
                                                         Module libXext.so.6 without build-id.
                                                         Module libX11.so.6 without build-id.
                                                         Module libQt6Sql.so.6 without build-id.
                                                         Module libQt6Network.so.6 without build-id.
                                                         Module libQt6Concurrent.so.6 without build-id.
                                                         Module libgcc_s.so.1 without build-id.
                                                         Module libstdc++.so.6 without build-id.
                                                         Module libQt6Core.so.6 without build-id.
                                                         Module libOpenGL.so.0 without build-id.
                                                         Module libGLX.so.0 without build-id.
                                                         Module libQt6Gui.so.6 without build-id.
                                                         Module libQt6Widgets.so.6 without build-id.
                                                         Module libalbert.so.0.23 without build-id.
                                                         Module .albert-wrapped without build-id.
                                                         Stack trace of thread 4260:
                                                         #0  0x00007f2d9189a492 _ZN6albert6toggleEv (libalbert.so.0.23 + 0x4c492)
                                                         #1  0x00007f2d918e574d _ZNSt17_Function_handlerIF7QStringRKS0_ENL7actionsMUlS2_E2_EE9_M_invokeERKSt9_Any_dataS2_ (libalbert.so.0.23 + 0x9774d)
                                                         #2  0x00007f2d918e6ded _ZN9RPCServer15onNewConnectionEv (libalbert.so.0.23 + 0x98ded)
                                                         #3  0x00007f2d8ffe4cc3 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x1e4cc3)
                                                         #4  0x00007f2d8f78456d _ZN19QLocalServerPrivate18_q_onNewConnectionEv (libQt6Network.so.6 + 0x16656d)
                                                         #5  0x00007f2d8ffe4f10 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x1e4f10)
                                                         #6  0x00007f2d8fff1e6f _ZN15QSocketNotifier9activatedE17QSocketDescriptorNS_4TypeENS_14QPrivateSignalE (libQt6Core.so.6 + 0x1f1e6f)
                                                         #7  0x00007f2d8fff2625 _ZN15QSocketNotifier5eventEP6QEvent (libQt6Core.so.6 + 0x1f2625)
                                                         #8  0x00007f2d91194d11 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x194d11)
                                                         #9  0x00007f2d8ff81ea0 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x181ea0)
                                                         #10 0x00007f2d9024e90c _ZL28socketNotifierSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x44e90c)
                                                         #11 0x00007f2d8f530744 g_main_dispatch (libglib-2.0.so.0 + 0x5a744)
                                                         #12 0x00007f2d8f533797 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5d797)
                                                         #13 0x00007f2d8f533d8c g_main_context_iteration (libglib-2.0.so.0 + 0x5dd8c)
                                                         #14 0x00007f2d9024d8dc _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x44d8dc)
                                                         #15 0x00007f2d8ff8ec53 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x18ec53)
                                                         #16 0x00007f2d913fa787 _ZN7QDialog4execEv (libQt6Widgets.so.6 + 0x3fa787)
                                                         #17 0x00007f2d9142c7fe _ZL17showNewMessageBoxP7QWidgetN11QMessageBox4IconERK7QStringS5_6QFlagsINS1_14StandardButtonEES7_ (libQt6Widgets.so.6 + 0x42c7fe)
                                                         #18 0x00007f2d9189b05a _ZL14messageHandler9QtMsgTypeRK18QMessageLogContextRK7QString (libalbert.so.0.23 + 0x4d05a)
                                                         #19 0x00007f2d8ff0b407 _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x10b407)
                                                         #20 0x00007f2d8fec3a93 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xc3a93)
                                                         #21 0x00007f2d9187fadc _ZN3App15loadAnyFrontendEv.cold (libalbert.so.0.23 + 0x31adc)
                                                         #22 0x00007f2d9189dc04 _ZN3App10initializeEv (libalbert.so.0.23 + 0x4fc04)
                                                         #23 0x00007f2d9188c869 main (libalbert.so.0.23 + 0x3e869)
                                                         #24 0x00007f2d8f83d10e __libc_start_call_main (libc.so.6 + 0x2a10e)
                                                         #25 0x00007f2d8f83d1c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                                                         #26 0x0000000000401045 _start (.albert-wrapped + 0x2045)
                                                         
                                                         Stack trace of thread 4341:
                                                         #0  0x00007f2d8f90f60f __poll (libc.so.6 + 0xfc60f)
                                                         #1  0x00007f2d7df832f6 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x832f6)
                                                         #2  0x00007f2d9012cde1 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x32cde1)
                                                         #3  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #4  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4415:
                                                         #0  0x00007f2d8f89dc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                                                         #1  0x00007f2d8f8a04c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                                                         #2  0x00007f2d1c7175a9 cnd_wait (iris_dri.so + 0x1175a9)
                                                         #3  0x00007f2d1c6f799b util_queue_thread_func (iris_dri.so + 0xf799b)
                                                         #4  0x00007f2d1c7174e7 impl_thrd_routine (iris_dri.so + 0x1174e7)
                                                         #5  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #6  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4343:
                                                         #0  0x00007f2d8f91acfd syscall (libc.so.6 + 0x107cfd)
                                                         #1  0x00007f2d8f58dd20 g_cond_wait (libglib-2.0.so.0 + 0xb7d20)
                                                         #2  0x00007f2d8f4fe02b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2802b)
                                                         #3  0x00007f2d8f4fe4b7 g_async_queue_pop (libglib-2.0.so.0 + 0x284b7)
                                                         #4  0x00007f2d7cba2113 fc_thread_func (libpangoft2-1.0.so.0 + 0xd113)
                                                         #5  0x00007f2d8f56054d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                                                         #6  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #7  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4414:
                                                         #0  0x00007f2d8f89dc5e __futex_abstimed_wait_common (libc.so.6 + 0x8ac5e)
                                                         #1  0x00007f2d8f8a04c0 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8d4c0)
                                                         #2  0x00007f2d1c7175a9 cnd_wait (iris_dri.so + 0x1175a9)
                                                         #3  0x00007f2d1c6f799b util_queue_thread_func (iris_dri.so + 0xf799b)
                                                         #4  0x00007f2d1c7174e7 impl_thrd_routine (iris_dri.so + 0x1174e7)
                                                         #5  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #6  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4324:
                                                         #0  0x00007f2d8f91acfd syscall (libc.so.6 + 0x107cfd)
                                                         #1  0x00007f2d8f58dd20 g_cond_wait (libglib-2.0.so.0 + 0xb7d20)
                                                         #2  0x00007f2d8f4fe02b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2802b)
                                                         #3  0x00007f2d8f560b92 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8ab92)
                                                         #4  0x00007f2d8f56054d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                                                         #5  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #6  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4325:
                                                         #0  0x00007f2d8f90f60f __poll (libc.so.6 + 0xfc60f)
                                                         #1  0x00007f2d8f5336f7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5d6f7)
                                                         #2  0x00007f2d8f533d8c g_main_context_iteration (libglib-2.0.so.0 + 0x5dd8c)
                                                         #3  0x00007f2d8f533dd1 glib_worker_main (libglib-2.0.so.0 + 0x5ddd1)
                                                         #4  0x00007f2d8f56054d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                                                         #5  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #6  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4265:
                                                         #0  0x00007f2d8f90f60f __poll (libc.so.6 + 0xfc60f)
                                                         #1  0x00007f2d8f5336f7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5d6f7)
                                                         #2  0x00007f2d8f533d8c g_main_context_iteration (libglib-2.0.so.0 + 0x5dd8c)
                                                         #3  0x00007f2d9024d8dc _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x44d8dc)
                                                         #4  0x00007f2d8ff8ec53 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x18ec53)
                                                         #5  0x00007f2d900947e5 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2947e5)
                                                         #6  0x00007f2d8f446fea _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x3dfea)
                                                         #7  0x00007f2d9012cde1 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x32cde1)
                                                         #8  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #9  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4342:
                                                         #0  0x00007f2d8f90f60f __poll (libc.so.6 + 0xfc60f)
                                                         #1  0x00007f2d7df832f6 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x832f6)
                                                         #2  0x00007f2d9012cde1 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x32cde1)
                                                         #3  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #4  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4327:
                                                         #0  0x00007f2d8f90f60f __poll (libc.so.6 + 0xfc60f)
                                                         #1  0x00007f2d8f5336f7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5d6f7)
                                                         #2  0x00007f2d8f53404f g_main_loop_run (libglib-2.0.so.0 + 0x5e04f)
                                                         #3  0x00007f2d8c061db6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x125db6)
                                                         #4  0x00007f2d8f56054d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                                                         #5  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #6  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         
                                                         Stack trace of thread 4328:
                                                         #0  0x00007f2d8f90f60f __poll (libc.so.6 + 0xfc60f)
                                                         #1  0x00007f2d8f5336f7 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5d6f7)
                                                         #2  0x00007f2d8f533d8c g_main_context_iteration (libglib-2.0.so.0 + 0x5dd8c)
                                                         #3  0x00007f2d7c3f689d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb89d)
                                                         #4  0x00007f2d8f56054d g_thread_proxy (libglib-2.0.so.0 + 0x8a54d)
                                                         #5  0x00007f2d8f8a1272 start_thread (libc.so.6 + 0x8e272)
                                                         #6  0x00007f2d8f91cdcc __clone3 (libc.so.6 + 0x109dcc)
                                                         ELF object binary architecture: AMD x86-64
Mai 01 19:19:35 nixos-host systemd[3639]: albert.service: Main process exited, code=dumped, status=11/SEGV
Mai 01 19:19:35 nixos-host systemd[3639]: albert.service: Failed with result 'core-dump'.
Mai 01 19:19:36 nixos-host systemd[3639]: albert.service: Scheduled restart job, restart counter is at 2.
Mai 01 19:19:36 nixos-host systemd[3639]: Started Application Launcher.
Mai 01 19:19:36 nixos-host albert[14451]: 19:19:36 [crit:albert] Albert has not been terminated properly. Please check your logs and report an issue.

```
