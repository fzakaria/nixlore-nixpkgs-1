From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-desktop/kwin: kwin crashing on login
Date: Thu, 18 Sep 2025 08:37:31 +0000
Message-ID: <420137.c3306250847@nixpkgs.nixlore.dev>
In-Reply-To: <420137@nixpkgs.nixlore.dev>
References: <420137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420137#issuecomment-3306250847
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some weeks without issues the problem appears again. Here is the core dump:
```bash
           PID: 3640 (.kwin_wayland-w)
           UID: 1000 (sven)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2025-09-18 08:21:39 CEST (2h 15min ago)
  Command Line: /nix/store/n9df7j5pnzv903yzxhywvsq9dy4ddyd6-kwin-6.4.5/bin/kwin_wayland --wayland-fd 7 --socket wayland-0 --xwayland-fd 8 --xwayland-fd 9 --xwayland-display :0 --xwayland-xauthority /run/user/1000/xauth_zcEUot --xwayland
    Executable: /nix/store/n9df7j5pnzv903yzxhywvsq9dy4ddyd6-kwin-6.4.5/bin/.kwin_wayland-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/plasma-kwin_wayland.service
          Unit: user@1000.service
     User Unit: plasma-kwin_wayland.service
         Slice: user-1000.slice
     Owner UID: 1000 (sven)
       Boot ID: d292d9e5f5a048ca8478cd4c7645b244
    Machine ID: 7d12db41181442f0b3962c997cfecc69
      Hostname: Yon
       Storage: /var/lib/systemd/coredump/core.\x2ekwin_wayland-w.1000.d292d9e5f5a048ca8478cd4c7645b244.3640.1758176499000000.zst (present)
  Size on Disk: 14.9M
       Message: Process 3640 (.kwin_wayland-w) of user 1000 dumped core.
                
                Module libdav1d.so.7 without build-id.
                Module libyuv.so without build-id.
                Module libavif.so.16 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libjxl_cms.so.0.11 without build-id.
                Module libjxl_threads.so.0.11 without build-id.
                Module libjxl.so.0.11 without build-id.
                Module libmng.so.2 without build-id.
                Module libraw.so.23 without build-id.
                Module libImath-3_2.so.30 without build-id.
                Module libOpenEXRCore-3_3.so.32 without build-id.
                Module libIex-3_3.so.32 without build-id.
                Module libIlmThread-3_3.so.32 without build-id.
                Module libOpenEXR-3_3.so.32 without build-id.
                Module libQt6Pdf.so.6 without build-id.
                Module libqpdf.so without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libtiff.so.6 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libatomic.so.1 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libnuma.so.1 without build-id.
                Module libaom.so.3 without build-id.
                Module libde265.so without build-id.
                Module libx265.so.215 without build-id.
                Module libheif.so.1 without build-id.
                Module libjasper.so.7 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libxcb-damage.so.0 without build-id.
                Module libeis.so.1 without build-id.
                Module libpipewire-module-session-manager.so without build-id.
                Module libpipewire-module-metadata.so without build-id.
                Module libpipewire-module-adapter.so without build-id.
                Module libpipewire-module-client-device.so without build-id.
                Module libpipewire-module-client-node.so without build-id.
                Module libpipewire-module-protocol-native.so without build-id.
                Module libpipewire-module-rt.so without build-id.
                Module libspa-dbus.so without build-id.
                Module libspa-journal.so without build-id.
                Module libspa-support.so without build-id.
                Module libpipewire-0.3.so.0 without build-id.
                Module libGL.so.1 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libunistring.so.5 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libduktape.so.207 without build-id.
                Module libgudev-1.0.so.0 without build-id.
                Module libxcb-util.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libXi.so.6 without build-id.
                Module libwacom.so.9 without build-id.
                Module libevdev.so.2 without build-id.
                Module libmtdev.so.1 without build-id.
                Module libxcb-image.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbis.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libvulkan.so without build-id.
                Module libXfixes.so.3 without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxcvt.so.0 without build-id.
                Module libdisplay-info.so.2 without build-id.
                Module libxcb-xinput.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libinput.so.10 without build-id.
                Module libgbm.so.1 without build-id.
                Module libxcb-xinerama.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libxcb-cursor.so.0 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libEGL.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libbz2.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libcap.so.2 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libqaccessibilityclient-qt6.so.0 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxcb-shape.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-composite.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Stack trace of thread 3640:
                #0  0x00007f550409caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                #1  0x00007f550404190e raise (libc.so.6 + 0x4190e)
                #2  0x00007f5507ff56f3 _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x56f3)
                #3  0x00007f55040419c0 __restore_rt (libc.so.6 + 0x419c0)
                #4  0x00007f5508713a38 _ZN4KWin6DrmGpuC2EPNS_10DrmBackendEiOSt10unique_ptrINS_9DrmDeviceESt14default_deleteIS4_EE (libkwin.so.6 + 0x713a38)
                #5  0x00007f55086d46fe _ZN4KWin10DrmBackend6addGpuERK7QString (libkwin.so.6 + 0x6d46fe)
                #6  0x00007f55086d5440 _ZN4KWin10DrmBackend15handleUdevEventEv (libkwin.so.6 + 0x6d5440)
                #7  0x00007f5504a257ee _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x2257ee)
                #8  0x00007f5504a346f3 _ZN15QSocketNotifier9activatedE17QSocketDescriptorNS_4TypeENS_14QPrivateSignalE (libQt6Core.so.6 + 0x2346f3)
                #9  0x00007f5504a34f8b _ZN15QSocketNotifier5eventEP6QEvent (libQt6Core.so.6 + 0x234f8b)
                #10 0x00007f5505fa1c2d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a1c2d)
                #11 0x00007f55049b76f8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1b76f8)
                #12 0x00007f5504b9a546 _ZN27QEventDispatcherUNIXPrivate23activateSocketNotifiersEv (libQt6Core.so.6 + 0x39a546)
                #13 0x00007f5504b9af76 _ZN20QEventDispatcherUNIX13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x39af76)
                #14 0x00007f5505800852 _ZN23QUnixEventDispatcherQPA13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Gui.so.6 + 0x800852)
                #15 0x00007f55049c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #16 0x00007f55049c1501 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c1501)
                #17 0x0000000000448e18 main (/nix/store/n9df7j5pnzv903yzxhywvsq9dy4ddyd6-kwin-6.4.5/bin/.kwin_wayland-wrapped + 0x48e18)
                #18 0x00007f550402a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #19 0x00007f550402a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #20 0x000000000044ca85 _start (/nix/store/n9df7j5pnzv903yzxhywvsq9dy4ddyd6-kwin-6.4.5/bin/.kwin_wayland-wrapped + 0x4ca85)
                
                Stack trace of thread 3686:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3688:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3654:
                #0  0x00007f5504114a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f5503aec368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
                #2  0x00007f5503aecb0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                #3  0x00007f5504ce5b93 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4e5b93)
                #4  0x00007f55049c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #5  0x00007f5504aef845 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2ef845)
                #6  0x00007f5505c51201 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x43201)
                #7  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #8  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #9  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3687:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3689:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3690:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3702:
                #0  0x00007f5504114a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f5503aec368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
                #2  0x00007f5503aecb0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                #3  0x00007f5504ce5b93 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4e5b93)
                #4  0x00007f55049c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #5  0x00007f5504aef845 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2ef845)
                #6  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #7  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #8  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3691:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3737:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3735:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3736:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3748:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 4907:
                #0  0x00007f5504114a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f5503aec368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
                #2  0x00007f5503aecb0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                #3  0x00007f5504ce5b93 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4e5b93)
                #4  0x00007f55049c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #5  0x00007f5504aef845 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2ef845)
                #6  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #7  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #8  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3738:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3681:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3739:
                #0  0x00007f5504114a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007f5503aec368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
                #2  0x00007f5503aecb0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
                #3  0x00007f5504ce5b93 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4e5b93)
                #4  0x00007f55049c649b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c649b)
                #5  0x00007f5504aef845 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2ef845)
                #6  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #7  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #8  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3700:
                #0  0x00007f55040e9223 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xe9223)
                #1  0x00007f55040f58e7 __nanosleep (libc.so.6 + 0xf58e7)
                #2  0x00007f55086e5eb3 _ZZN4KWin15DrmCommitThreadC4EPNS_6DrmGpuERK7QStringENKUlvE_clEv (libkwin.so.6 + 0x6e5eb3)
                #3  0x00007f55086e6276 _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZN7QThread6createIZN4KWin15DrmCommitThreadC4EPNSF_6DrmGpuERK7QStringEUlvE_JEEEPSD_OT_DpOT0_EUlDpOT_E_EEEEvEEE9_M_invokeERKSt9_Any_data (libkwin.so.6 + 0x6e6276)
                #4  0x00007f55086e64de _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb (libkwin.so.6 + 0x6e64de)
                #5  0x00007f550409fffb __pthread_once_slow.isra.0 (libc.so.6 + 0x9fffb)
                #6  0x00007f55040a0071 pthread_once@GLIBC_2.2.5 (libc.so.6 + 0xa0071)
                #7  0x00007f55086e27cb _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZN7QThread6createIZN4KWin15DrmCommitThreadC4EPNS6_6DrmGpuERK7QStringEUlvE_JEEEPS4_OT_DpOT0_EUlDpOT_E_EEEEvE17_M_complete_asyncEv (libkwin.so.6 + 0x6e27cb)
                #8  0x00007f5504aefed7 _ZN19QThreadCreateThread3runEv (libQt6Core.so.6 + 0x2efed7)
                #9  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #10 0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #11 0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 3742:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f550409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f5504ba6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f5504ba30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 4972:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 4996:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f550409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f5504ba6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f5504ba30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 4995:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f550409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f5504ba6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f5504ba30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 4997:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f550409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f5504ba6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f5504ba30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 4998:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f550409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00007f5504ba6631 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3a6631)
                #3  0x00007f5504ba30dd _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x3a30dd)
                #4  0x00007f5504b98099 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x398099)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 4973:
                #0  0x00007f5504097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f5504099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f54f5241c09 cnd_wait (libgallium-25.2.2.so + 0x641c09)
                #3  0x00007f54f5209d4b util_queue_thread_func (libgallium-25.2.2.so + 0x609d4b)
                #4  0x00007f54f5241b38 impl_thrd_routine (libgallium-25.2.2.so + 0x641b38)
                #5  0x00007f550409a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f5504122d2c __clone3 (libc.so.6 + 0x122d2c)
                ELF object binary architecture: AMD x86-64
```
