From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: some apps crash when connected screen is turned off and back on
Date: Sun, 01 Jun 2025 10:19:17 +0000
Message-ID: <412073.c2926977750@nixpkgs.nixlore.dev>
In-Reply-To: <412073@nixpkgs.nixlore.dev>
References: <412073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412073#issuecomment-2926977750
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you launch Kate/Konsole from the command line (preferably from a tmux session so you don't loose your crash log) and paste the crash log here? Please also include the logs from journalctl -b 0 (only include logs upto 1 minute before and after the crash, not more).

stdout/stderr from `konsole`; the first three get printed when it gets started, `KCrash` and the segfault appear when it crashes;
```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
QLayout: Cannot add a null widget to QHBoxLayout/
KCrash: Application '.konsole-wrapped' crashing... crashRecursionCounter = 2
[1]    8877 segmentation fault (core dumped)  konsole
```
`journalctl --full --system --follow` from the moment i turn the screen back on:
```
Jun 01 11:29:49 microlith kernel: .xdg-desktop-po[5975]: segfault at 560e8b8c4a3a ip 0000560bc23ba1b6 sp 00007fee113fc4d0 error 6 in .xdg-desktop-portal-cosmic-wrapped[10241b6,560bc1572000+1842000] likely on CPU 10 (core 10, socket 0)
Jun 01 11:29:49 microlith kernel: Code: 39 f5 74 23 49 8b 55 08 49 3b 56 08 0f 85 54 01 00 00 49 8b 36 49 8b 7d 00 ff 15 15 22 4e 01 85 c0 0f 85 3f 01 00 00 48 8b 03 <f0> 48 ff 00 4c 8b 74 24 10 0f 8e 98 f1 ff ff 48 8b 03 48 8b 4b 18
Jun 01 11:29:49 microlith systemd-coredump[11373]: Process 11272 (.konsole-wrappe) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Jun 01 11:29:49 microlith systemd-coredump[11372]: Process 5443 (.xdg-desktop-po) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Jun 01 11:29:49 microlith systemd[1]: Started Process Core Dump (PID 11373/UID 0).
Jun 01 11:29:49 microlith systemd[1]: Started Process Core Dump (PID 11372/UID 0).
Jun 01 11:29:49 microlith systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
Jun 01 11:29:49 microlith systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
Jun 01 11:29:49 microlith systemd[1]: systemd-coredump@4-11373-0.service: Deactivated successfully.
Jun 01 11:29:49 microlith systemd[1]: systemd-coredump@4-11373-0.service: Consumed 260ms CPU time, 137.8M memory peak, 16K read from disk, 2.8M written to disk.
Jun 01 11:29:49 microlith drkonqi-coredump-processor[11377]: "/nix/store/mpn4k7l9lxr1dzi8zjg1hs3a6sg3qw72-konsole-25.04.1/bin/.konsole-wrapped" 11272 "/var/lib/systemd/coredump/core.\\x2ekonsole-wrappe.1000.090b7800d61847dbbdcc614c445822a3.11272.1748770189000000.zst"
Jun 01 11:29:49 microlith drkonqi-coredump-processor[11380]: "/nix/store/0d2a9m7n8bji1q8vrmabj380mwzlvd35-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/.xdg-desktop-portal-cosmic-wrapped" 5443 "/var/lib/systemd/coredump/core.\\x2exdg-desktop-po.1000.090b7800d61847dbbdcc614c445822a3.5443.1748770189000000.zst"
Jun 01 11:29:49 microlith systemd[1]: systemd-coredump@5-11372-0.service: Deactivated successfully.
Jun 01 11:29:49 microlith systemd[1]: systemd-coredump@5-11372-0.service: Consumed 509ms CPU time, 240.2M memory peak, 20M read from disk, 4.5M written to disk.
Jun 01 11:29:49 microlith systemd[1]: drkonqi-coredump-processor@4-11373-0.service: Deactivated successfully.
Jun 01 11:29:49 microlith systemd[1]: drkonqi-coredump-processor@4-11373-0.service: Consumed 45ms CPU time, 11M memory peak, 14.5M read from disk.
Jun 01 11:29:49 microlith systemd[1]: drkonqi-coredump-processor@5-11372-0.service: Deactivated successfully.
Jun 01 11:29:49 microlith systemd[1]: drkonqi-coredump-processor@5-11372-0.service: Consumed 43ms CPU time, 11.7M memory peak, 16M read from disk.
Jun 01 11:29:50 microlith kernel: [drm:retrieve_link_cap [amdgpu]] *ERROR* retrieve_link_cap: Read receiver caps dpcd data failed.
Jun 01 11:29:53 microlith dbus-daemon[1229]: [system] Rejected send message, 7 matched rules; type="method_call", sender=":1.302" (uid=1000 pid=11477 comm="cosmic-applet-network") interface="org.freedesktop.NetworkManager.Settings" member="LoadConnections" error name="(unset)" requested_reply="0" destination="org.freedesktop.NetworkManager" (uid=0 pid=1371 comm="/nix/store/4jwa8pq2vi8cbng30rvcjj4ry6xvpghn-networ")
Jun 01 11:29:53 microlith dbus-daemon[1229]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.303' (uid=1000 pid=11483 comm="cosmic-applet-time")
Jun 01 11:29:53 microlith systemd[1]: Starting Time & Date Service...
Jun 01 11:29:53 microlith systemd[1]: Started Time & Date Service.
Jun 01 11:29:53 microlith dbus-daemon[1229]: [system] Successfully activated service 'org.freedesktop.timedate1'
Jun 01 11:29:53 microlith systemd-timedated[11536]: /dev/rtc is busy. Is somebody keeping it open continuously? That's not a good idea... Returning a bogus RTC timestamp.
```
And this is from `journalctl --full --user --follow`
```
Jun 01 11:34:08 microlith systemd[5324]: Started app-org.kde.konsole-12046.scope.
Jun 01 11:34:21 microlith .cosmic-comp-wrapped[5354]: Failed to set xwayland primary output: The provided output wasn't known to Xwayland
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletPower: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletTime: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletNotifications: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletBluetooth: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicPanelWorkspacesButton: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletTiling: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletNetwork: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletStatusArea: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicPanelAppButton: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletInputSources: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletMinimize: exited with code 137
Jun 01 11:34:21 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletAudio: exited with code 137
Jun 01 11:34:21 microlith systemd-coredump[12181]: [🡕] Process 12046 (.konsole-wrappe) of user 1000 dumped core.
                                                   
                                                   Module libunistring.so.5 without build-id.
                                                   Module libselinux.so.1 without build-id.
                                                   Module libpsl.so.5 without build-id.
                                                   Module libssh2.so.1 without build-id.
                                                   Module libidn2.so.0 without build-id.
                                                   Module libnghttp2.so.14 without build-id.
                                                   Module libmp3lame.so.0 without build-id.
                                                   Module libmpg123.so.0 without build-id.
                                                   Module libopus.so.0 without build-id.
                                                   Module libvorbisenc.so.2 without build-id.
                                                   Module libFLAC.so.14 without build-id.
                                                   Module libduktape.so.207 without build-id.
                                                   Module libsndfile.so.1 without build-id.
                                                   Module libogg.so.0 without build-id.
                                                   Module libvorbis.so.0 without build-id.
                                                   Module libgomp.so.1 without build-id.
                                                   Module libgraphite2.so.3 without build-id.
                                                   Module libexpat.so.1 without build-id.
                                                   Module libpcre2-8.so.0 without build-id.
                                                   Module libffi.so.8 without build-id.
                                                   Module libpxbackend-1.0.so without build-id.
                                                   Module libbrotlicommon.so.1 without build-id.
                                                   Module libkeyutils.so.1 without build-id.
                                                   Module libkrb5support.so.0 without build-id.
                                                   Module libcom_err.so.3 without build-id.
                                                   Module libk5crypto.so.3 without build-id.
                                                   Module libkrb5.so.3 without build-id.
                                                   Module libimobiledevice-glue-1.0.so.0 without build-id.
                                                   Module libusbmuxd-2.0.so.7 without build-id.
                                                   Module libcap.so.2 without build-id.
                                                   Module libXdmcp.so.6 without build-id.
                                                   Module libXau.so.6 without build-id.
                                                   Module libpulsecommon-17.0.so without build-id.
                                                   Module liblzma.so.5 without build-id.
                                                   Module libbz2.so.1 without build-id.
                                                   Module libltdl.so.7 without build-id.
                                                   Module libvorbisfile.so.3 without build-id.
                                                   Module libpcre2-16.so.0 without build-id.
                                                   Module libb2.so.1 without build-id.
                                                   Module libdouble-conversion.so.3 without build-id.
                                                   Module libGLdispatch.so.0 without build-id.
                                                   Module libXext.so.6 without build-id.
                                                   Module libfreetype.so.6 without build-id.
                                                   Module libmd4c.so.0 without build-id.
                                                   Module libharfbuzz.so.0 without build-id.
                                                   Module libpng16.so.16 without build-id.
                                                   Module libfontconfig.so.1 without build-id.
                                                   Module libEGL.so.1 without build-id.
                                                   Module libvulkan.so without build-id.
                                                   Module libproxy.so.1 without build-id.
                                                   Module libzstd.so.1 without build-id.
                                                   Module libbrotlidec.so.1 without build-id.
                                                   Module libgssapi_krb5.so.2 without build-id.
                                                   Module libplist-2.0.so.4 without build-id.
                                                   Module libimobiledevice-1.0.so.6 without build-id.
                                                   Module libxcb-keysyms.so.1 without build-id.
                                                   Module libXfixes.so.3 without build-id.
                                                   Module libxcb-res.so.0 without build-id.
                                                   Module libxcb.so.1 without build-id.
                                                   Module libattr.so.1 without build-id.
                                                   Module libacl.so.1 without build-id.
                                                   Module libicudata.so.76 without build-id.
                                                   Module libpulse.so.0 without build-id.
                                                   Module libxkbcommon.so.0 without build-id.
                                                   Module libcanberra.so.0 without build-id.
                                                   Module libgcc_s.so.1 without build-id.
                                                   Module libstdc++.so.6 without build-id.
                                                   Module libOpenGL.so.0 without build-id.
                                                   Module libGLX.so.0 without build-id.
                                                   Module libX11.so.6 without build-id.
                                                   Module libicui18n.so.76 without build-id.
                                                   Module libicuuc.so.76 without build-id.
                                                   Module libz.so.1 without build-id.
                                                   Stack trace of thread 12046:
                                                   #0  0x00007f6415c99cdc __pthread_kill_implementation (libc.so.6 + 0x99cdc)
                                                   #1  0x00007f6415c413c6 raise (libc.so.6 + 0x413c6)
                                                   #2  0x00007f64188476af _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x56af)
                                                   #3  0x00007f6415c41470 __restore_rt (libc.so.6 + 0x41470)
                                                   #4  0x00007f64148a4070 wl_proxy_get_listener (libwayland-client.so.0 + 0x7070)
                                                   #5  0x00007f6411fb1ced _ZN9QtWayland9wl_output10fromObjectEP9wl_output (libQt6WaylandClient.so.6 + 0xcbced)
                                                   #6  0x00007f6411f972cd _ZN15QtWaylandClient14QWaylandScreen12fromWlOutputEP9wl_output (libQt6WaylandClient.so.6 + 0xb12cd)
                                                   #7  0x00007f6411f9c9ac _ZN15QtWaylandClient15QWaylandSurface13surface_leaveEP9wl_output (libQt6WaylandClient.so.6 + 0xb69ac)
                                                   #8  0x00007f64109b6052 ffi_call_unix64 (libffi.so.8 + 0xa052)
                                                   #9  0x00007f64109b45cd ffi_call_int (libffi.so.8 + 0x85cd)
                                                   #10 0x00007f64109b556e ffi_call (libffi.so.8 + 0x956e)
                                                   #11 0x00007f64148a7dd1 wl_closure_invoke (libwayland-client.so.0 + 0xadd1)
                                                   #12 0x00007f64148a3c2f dispatch_event (libwayland-client.so.0 + 0x6c2f)
                                                   #13 0x00007f64148a4f4b wl_display_dispatch_queue_pending (libwayland-client.so.0 + 0x7f4b)
                                                   #14 0x00007f6411f74342 _ZN15QtWaylandClient11EventThread21readAndDispatchEventsEv (libQt6WaylandClient.so.6 + 0x8e342)
                                                   #15 0x00007f6411f6d261 _ZN15QtWaylandClient15QWaylandDisplay13flushRequestsEv (libQt6WaylandClient.so.6 + 0x87261)
                                                   #16 0x00007f641660dd97 _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x20dd97)
                                                   #17 0x00007f64179a1baa _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a1baa)
                                                   #18 0x00007f64165b2698 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1b2698)
                                                   #19 0x00007f64165b63e4 _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt6Core.so.6 + 0x1b63e4)
                                                   #20 0x00007f64168c42c7 _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x4c42c7)
                                                   #21 0x00007f641289d81e g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x6181e)
                                                   #22 0x00007f641289fa90 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63a90)
                                                   #23 0x00007f64128a02bc g_main_context_iteration (libglib-2.0.so.0 + 0x642bc)
                                                   #24 0x00007f64168c39a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
                                                   #25 0x00007f64165c0beb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
                                                   #26 0x00007f64165bc02e _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1bc02e)
                                                   #27 0x0000000000405b7a main (/nix/store/mpn4k7l9lxr1dzi8zjg1hs3a6sg3qw72-konsole-25.04.1/bin/.konsole-wrapped + 0x5b7a)
                                                   #28 0x00007f6415c2a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                                                   #29 0x00007f6415c2a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                                                   #30 0x0000000000405e25 _start (/nix/store/mpn4k7l9lxr1dzi8zjg1hs3a6sg3qw72-konsole-25.04.1/bin/.konsole-wrapped + 0x5e25)
                                                   
                                                   Stack trace of thread 12049:
                                                   #0  0x00007f6415d0d80f __poll (libc.so.6 + 0x10d80f)
                                                   #1  0x00007f6411f74523 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8e523)
                                                   #2  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #3  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #4  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12054:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
                                                   #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
                                                   #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12077:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
                                                   #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
                                                   #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12047:
                                                   #0  0x00007f6415d0de0e ppoll (libc.so.6 + 0x10de0e)
                                                   #1  0x00007f641289fb8b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b8b)
                                                   #2  0x00007f64128a02bc g_main_context_iteration (libglib-2.0.so.0 + 0x642bc)
                                                   #3  0x00007f64168c39a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
                                                   #4  0x00007f64165c0beb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
                                                   #5  0x00007f64166e0710 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e0710)
                                                   #6  0x00007f6417766cde _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x41cde)
                                                   #7  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #8  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #9  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12078:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
                                                   #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
                                                   #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12088:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
                                                   #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
                                                   #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12048:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
                                                   #2  0x00007f64167904cb _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3904cb)
                                                   #3  0x00007f6411f744cb _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8e4cb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12053:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
                                                   #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
                                                   #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12055:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
                                                   #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
                                                   #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   
                                                   Stack trace of thread 12155:
                                                   #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
                                                   #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
                                                   #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
                                                   #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
                                                   #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                                                   #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
                                                   #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
                                                   ELF object binary architecture: AMD x86-64
Jun 01 11:34:22 microlith systemd[5324]: Started Launch DrKonqi for a systemd-coredump crash (PID 12182/UID 0).
Jun 01 11:34:22 microlith drkonqi[12194]: excavating QList("dump", "COREDUMP_FILENAME=/var/lib/systemd/coredump/core.\\x2ekonsole-wrappe.1000.090b7800d61847dbbdcc614c445822a3.12046.1748770461000000.zst")
Jun 01 11:34:22 microlith drkonqi[12194]: void ReportInterface::maybePickUpPostbox()
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:            PID: 12046 (.konsole-wrappe)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:            UID: 1000 (ar)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:            GID: 1000 (ar)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:         Signal: 11 (SEGV)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:      Timestamp: Sun 2025-06-01 11:34:21 CEST (1s ago)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:   Command Line: konsole
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:     Executable: /nix/store/mpn4k7l9lxr1dzi8zjg1hs3a6sg3qw72-konsole-25.04.1/bin/.konsole-wrapped
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:  Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole-12046.scope
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:           Unit: user@1000.service
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:      User Unit: app-org.kde.konsole-12046.scope
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:          Slice: user-1000.slice
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:      Owner UID: 1000 (ar)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:        Boot ID: 090b7800d61847dbbdcc614c445822a3
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:     Machine ID: a52d3393cae545a5905db9acf8dba625
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:       Hostname: microlith
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:        Storage: /var/lib/systemd/coredump/core.\x2ekonsole-wrappe.1000.090b7800d61847dbbdcc614c445822a3.12046.1748770461000000.zst (present)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:   Size on Disk: 2.8M
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:        Message: Process 12046 (.konsole-wrappe) of user 1000 dumped core.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libunistring.so.5 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libselinux.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libpsl.so.5 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libssh2.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libidn2.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libnghttp2.so.14 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libmp3lame.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libmpg123.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libopus.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libvorbisenc.so.2 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libFLAC.so.14 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libduktape.so.207 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libsndfile.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libogg.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libvorbis.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libgomp.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libgraphite2.so.3 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libexpat.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libpcre2-8.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libffi.so.8 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libpxbackend-1.0.so without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libbrotlicommon.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libkeyutils.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libkrb5support.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libcom_err.so.3 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libk5crypto.so.3 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libkrb5.so.3 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libimobiledevice-glue-1.0.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libusbmuxd-2.0.so.7 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libcap.so.2 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libXdmcp.so.6 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libXau.so.6 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libpulsecommon-17.0.so without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module liblzma.so.5 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libbz2.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libltdl.so.7 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libvorbisfile.so.3 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libpcre2-16.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libb2.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libdouble-conversion.so.3 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libGLdispatch.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libXext.so.6 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libfreetype.so.6 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libmd4c.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libharfbuzz.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libpng16.so.16 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libfontconfig.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libEGL.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libvulkan.so without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libproxy.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libzstd.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libbrotlidec.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libgssapi_krb5.so.2 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libplist-2.0.so.4 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libimobiledevice-1.0.so.6 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libxcb-keysyms.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libXfixes.so.3 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libxcb-res.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libxcb.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libattr.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libacl.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libicudata.so.76 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libpulse.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libxkbcommon.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libcanberra.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libgcc_s.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libstdc++.so.6 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libOpenGL.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libGLX.so.0 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libX11.so.6 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libicui18n.so.76 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libicuuc.so.76 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Module libz.so.1 without build-id.
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12046:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c99cdc __pthread_kill_implementation (libc.so.6 + 0x99cdc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c413c6 raise (libc.so.6 + 0x413c6)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f64188476af _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x56af)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f6415c41470 __restore_rt (libc.so.6 + 0x41470)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64148a4070 wl_proxy_get_listener (libwayland-client.so.0 + 0x7070)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6411fb1ced _ZN9QtWayland9wl_output10fromObjectEP9wl_output (libQt6WaylandClient.so.6 + 0xcbced)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6411f972cd _ZN15QtWaylandClient14QWaylandScreen12fromWlOutputEP9wl_output (libQt6WaylandClient.so.6 + 0xb12cd)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #7  0x00007f6411f9c9ac _ZN15QtWaylandClient15QWaylandSurface13surface_leaveEP9wl_output (libQt6WaylandClient.so.6 + 0xb69ac)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #8  0x00007f64109b6052 ffi_call_unix64 (libffi.so.8 + 0xa052)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #9  0x00007f64109b45cd ffi_call_int (libffi.so.8 + 0x85cd)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #10 0x00007f64109b556e ffi_call (libffi.so.8 + 0x956e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #11 0x00007f64148a7dd1 wl_closure_invoke (libwayland-client.so.0 + 0xadd1)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #12 0x00007f64148a3c2f dispatch_event (libwayland-client.so.0 + 0x6c2f)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #13 0x00007f64148a4f4b wl_display_dispatch_queue_pending (libwayland-client.so.0 + 0x7f4b)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #14 0x00007f6411f74342 _ZN15QtWaylandClient11EventThread21readAndDispatchEventsEv (libQt6WaylandClient.so.6 + 0x8e342)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #15 0x00007f6411f6d261 _ZN15QtWaylandClient15QWaylandDisplay13flushRequestsEv (libQt6WaylandClient.so.6 + 0x87261)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #16 0x00007f641660dd97 _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x20dd97)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #17 0x00007f64179a1baa _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a1baa)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #18 0x00007f64165b2698 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1b2698)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #19 0x00007f64165b63e4 _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt6Core.so.6 + 0x1b63e4)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #20 0x00007f64168c42c7 _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x4c42c7)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #21 0x00007f641289d81e g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x6181e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #22 0x00007f641289fa90 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63a90)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #23 0x00007f64128a02bc g_main_context_iteration (libglib-2.0.so.0 + 0x642bc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #24 0x00007f64168c39a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #25 0x00007f64165c0beb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #26 0x00007f64165bc02e _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1bc02e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #27 0x0000000000405b7a main (/nix/store/mpn4k7l9lxr1dzi8zjg1hs3a6sg3qw72-konsole-25.04.1/bin/.konsole-wrapped + 0x5b7a)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #28 0x00007f6415c2a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #29 0x00007f6415c2a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #30 0x0000000000405e25 _start (/nix/store/mpn4k7l9lxr1dzi8zjg1hs3a6sg3qw72-konsole-25.04.1/bin/.konsole-wrapped + 0x5e25)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12049:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415d0d80f __poll (libc.so.6 + 0x10d80f)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6411f74523 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8e523)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12054:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12077:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12047:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415d0de0e ppoll (libc.so.6 + 0x10de0e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f641289fb8b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63b8b)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f64128a02bc g_main_context_iteration (libglib-2.0.so.0 + 0x642bc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f64168c39a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64165c0beb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f64166e0710 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e0710)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6417766cde _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x41cde)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #7  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #8  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #9  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12078:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12088:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12048:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97010 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97010)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f64167904cb _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3904cb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f6411f744cb _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8e4cb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12053:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12055:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 Stack trace of thread 12155:
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #0  0x00007f6415c9438e __futex_abstimed_wait_common (libc.so.6 + 0x9438e)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #1  0x00007f6415c97335 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97335)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #2  0x00007f6416790445 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x390445)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #3  0x00007f641678d0bb _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x38d0bb)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #4  0x00007f64167823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #5  0x00007f6415c97e63 start_thread (libc.so.6 + 0x97e63)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 #6  0x00007f6415d1bdbc __clone3 (libc.so.6 + 0x11bdbc)
Jun 01 11:34:22 microlith drkonqi-coredump-launcher[12208]:                 ELF object binary architecture: AMD x86-64
Jun 01 11:34:22 microlith drkonqi[12194]: kf5idletime_wayland: This plugin does not support polling idle time
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Unknown hint: x-kde-eventId
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Unknown hint: x-kde-skipGrouping
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Unknown hint: x-kde-appname
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264581Z  WARN cosmic_notifications_util: Unknown hint: x-kde-eventId
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264593Z  WARN cosmic_notifications_util: Unknown hint: x-kde-skipGrouping
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264598Z  WARN cosmic_notifications_util: Unknown hint: x-kde-appname
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264685Z ERROR cosmic_notifications::subscriptions::notifications: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith .cosmic-notifications-wrapped[5430]: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264715Z ERROR cosmic_notifications::subscriptions::notifications: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264743Z ERROR cosmic_notifications::subscriptions::notifications: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264770Z ERROR cosmic_notifications::subscriptions::notifications: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith cosmic-session[5340]: 2025-06-01T09:34:22.264800Z ERROR cosmic_notifications::subscriptions::notifications: Failed to notify applet of notification I/O error: Broken pipe (os error 32)
Jun 01 11:34:22 microlith drkonqi[12194]: Core dump excavation complete 0 QProcess::NormalExit
Jun 01 11:34:22 microlith drkonqi[12194]: org.kde.drkonqi.bugzilla: ProtocolException: "Error transferring https://bugs.kde.org/rest/product/ - server replied: " 203 "Error transferring https://bugs.kde.org/rest/product/ - server replied: " "Error transferring https://bugs.kde.org/rest/product/ - server replied: "
Jun 01 11:34:22 microlith drkonqi[12194]: org.kde.drkonqi: "Error transferring https://bugs.kde.org/rest/product/ - server replied: "
Jun 01 11:34:23 microlith .cosmic-comp-wrapped[5354]: Failed to set xwayland primary output: The provided output wasn't known to Xwayland
Jun 01 11:34:23 microlith drkonqi[12194]: org.kde.drkonqi: Could not open sentry payload file "/tmp/drkonqi-eVNFSI/sentry_payload.json"
Jun 01 11:34:23 microlith drkonqi[12194]: void ReportInterface::maybePickUpPostbox()
Jun 01 11:34:23 microlith systemd[5324]: drkonqi-sentry-postman.path: Trigger limit hit, refusing further activation.
Jun 01 11:34:23 microlith systemd[5324]: drkonqi-sentry-postman.path: Failed with result 'trigger-limit-hit'.
Jun 01 11:34:24 microlith .cosmic-comp-wrapped[5354]: Failed to destroy old mode property blob: No such file or directory (os error 2)
Jun 01 11:34:24 microlith .cosmic-comp-wrapped[5354]: Failed to set xwayland primary output: The provided output wasn't known to Xwayland
Jun 01 11:34:25 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletStatusArea: Bus name 'org.kde.StatusNotifierWatcher' already owned
Jun 01 11:34:25 microlith .cosmic-panel-wrapped[5431]: com.system76.CosmicAppletBattery: exited with code 0
```
> Do you have XWayland enabled or disabled?

unset in my configs, defaulted to true

> Do you have any other DE or WM enabled alongside COSMIC?

Plasma6

> Are you using Nvidia GPU as primary?

No, i don't have nvidia gpus in my systems, and i have no dual-gpu systems.

Initially reported on a desktop system with radeon 6900xt; reproduced with radeon 780m (laptop/tablet igpu).

> what kernel version is your system on?

Initially reported on 6.14.8, just reproduced with 6.15.0, both from nixos-unstable.

> Can you share the output of journalctl -b 0 -xeu systemd-oomd.service?

The only messages there are from the service starting at boot time:
```
❯ journalctl --no-pager -b 0 -xeu systemd-oomd.service
Jun 01 11:17:24 microlith systemd-oomd[731]: No swap; memory pressure usage will be degraded
Jun 01 11:17:24 microlith systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
░░ Subject: A start job for unit systemd-oomd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-oomd.service has finished successfully.
░░ 
░░ The job identifier is 351.
```
The `XWayland` question led me to checking out another thing: the default `QT_QPA_PLATFORM` env var, controlling what rendering backends Qt should attempt to use (in order) is `wayland;xcb`. Setting it only to `wayland` doesn't change the behavior - apps still crash. Setting it to `xcb` stops them from crashing, but also makes them not start reliably (probably worth another bugreport, but I don't have a reliable way to reproduce it yet).

I've also tried some non-kde/non-plasma Qt apps that I don't normally use, through `nix-shell -p`, like `lxqt.qterminal`, `lxqt.pcmanfm-qt`, or `qdbusviewer` from `qt6Packages.qttools`; the last one should have the smallest dependency tree when trying to reproduce the bug. Those crash as well in identical manner.
