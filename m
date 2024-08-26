From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QTPass segfaults
Date: Mon, 26 Aug 2024 10:22:10 +0000
Message-ID: <336760.c2309869493@nixpkgs.nixlore.dev>
In-Reply-To: <336760@nixpkgs.nixlore.dev>
References: <336760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336760#issuecomment-2309869493
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the coredump from `coredumpctl`:
```
           PID: 89234 (.qtpass-wrapped)
           UID: 1000 (m)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Sat 2024-08-24 09:08:26 CEST (2 days ago)
  Command Line: qtpass
    Executable: /nix/store/zcvw1fl4sd8rpyqqrr0b7xrgfa082hlq-qtpass-1.4.0/bin/.qtpass-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole-64feef481abd475bb550a91a747306cf.scope
          Unit: user@1000.service
     User Unit: app-org.kde.konsole-64feef481abd475bb550a91a747306cf.scope
         Slice: user-1000.slice
     Owner UID: 1000 (m)
       Boot ID: ed1ef35654dd45eb9e942c224ce526a1
    Machine ID: 4b04f5b8bf864adfa53a857712df530e
      Hostname: takeshi
       Storage: /var/lib/systemd/coredump/core.\x2eqtpass-wrapped.1000.ed1ef35654dd45eb9e942c224ce526a1.89234.1724483306000000.zst (present)
  Size on Disk: 2.9M
       Message: Process 89234 (.qtpass-wrapped) of user 1000 dumped core.
                
                Module libjpeg.so.62 without build-id.
                Module libqjpeg.so without build-id.
                Module libqico.so without build-id.
                Module libqgif.so without build-id.
                Module libqsvg.so without build-id.
                Module libqsvgicon.so without build-id.
                Module libxdg-shell.so without build-id.
                Module libgomp.so.1 without build-id.
                Module libKF5Style.so.5 without build-id.
                Module libbreezecommon5.so.5 without build-id.
                Module libKF5Kirigami2.so.5 without build-id.
                Module breeze.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.2 without build-id.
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
                Module libEGL.so.1 without build-id.
                Module libqt-plugin-wayland-egl.so without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.12 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module liblzma.so.5 without build-id.
                Module libpulse-mainloop-glib.so.0 without build-id.
                Module libpulse.so.0 without build-id.
                Module libudev.so.1 without build-id.
                Module libKF5Archive.so.5 without build-id.
                Module libQt5Svg.so.5 without build-id.
                Module libQt5PrintSupport.so.5 without build-id.
                Module libKF5GlobalAccel.so.5 without build-id.
                Module libKF5DBusAddons.so.5 without build-id.
                Module libKF5Crash.so.5 without build-id.
                Module libXrender.so.1 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libdbusmenu-qt5.so.2 without build-id.
                Module libphonon4qt5.so.4 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libQt5QuickTemplates2.so.5 without build-id.
                Module libQt5Concurrent.so.5 without build-id.
                Module libKF5CoreAddons.so.5 without build-id.
                Module libQt5X11Extras.so.5 without build-id.
                Module libKF5ConfigCore.so.5 without build-id.
                Module libQt5Xml.so.5 without build-id.
                Module libKF5Solid.so.5 without build-id.
                Module libKF5ItemViews.so.5 without build-id.
                Module libKF5Codecs.so.5 without build-id.
                Module libKF5WidgetsAddons.so.5 without build-id.
                Module libKF5AuthCore.so.5 without build-id.
                Module libKF5Auth.so.5 without build-id.
                Module libKF5ConfigGui.so.5 without build-id.
                Module libKF5GuiAddons.so.5 without build-id.
                Module libKF5I18n.so.5 without build-id.
                Module libKF5ConfigWidgets.so.5 without build-id.
                Module libKF5IconThemes.so.5 without build-id.
                Module libKF5XmlGui.so.5 without build-id.
                Module libKF5Bookmarks.so.5 without build-id.
                Module libKF5Completion.so.5 without build-id.
                Module libKF5Service.so.5 without build-id.
                Module libKF5JobWidgets.so.5 without build-id.
                Module libQt5Qml.so.5 without build-id.
                Module libQt5QmlModels.so.5 without build-id.
                Module libQt5Quick.so.5 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libKF5WaylandClient.so.5 without build-id.
                Module libKF5WindowSystem.so.5 without build-id.
                Module libKF5Notifications.so.5 without build-id.
                Module libQt5QuickControls2.so.5 without build-id.
                Module libcomposeplatforminputcontextplugin.so without build-id.
                Module libcap.so.2 without build-id.
                Module libexpat.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libQt5DBus.so.5 without build-id.
                Module libQt5WaylandClient.so.5 without build-id.
                Module libqwayland-generic.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libGLX.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libicudata.so.74 without build-id.
                Module libicuuc.so.74 without build-id.
                Module libicui18n.so.74 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libGL.so.1 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Network.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module .qtpass-wrapped without build-id.
                Stack trace of thread 89234:
                #0  0x00007f82dd15b430 _ZNK7QScreen8geometryEv (libQt5Gui.so.5 + 0x15b430)
                #1  0x000000000042489c main (.qtpass-wrapped + 0x2489c)
                #2  0x00007f82dc23314e __libc_start_call_main (libc.so.6 + 0x2a14e)
                #3  0x00007f82dc233209 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a209)
                #4  0x0000000000425515 _start (.qtpass-wrapped + 0x25515)
                
                Stack trace of thread 89239:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82c9f175e9 cnd_wait (radeonsi_dri.so + 0x1175e9)
                #3  0x00007f82c9ef79db util_queue_thread_func (radeonsi_dri.so + 0xf79db)
                #4  0x00007f82c9f17527 impl_thrd_routine (radeonsi_dri.so + 0x117527)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89237:
                #0  0x00007f82dc30ad1f __poll (libc.so.6 + 0x101d1f)
                #1  0x00007f82d8d2d651 _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7d651)
                #2  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #3  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #4  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89243:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82c9f175e9 cnd_wait (radeonsi_dri.so + 0x1175e9)
                #3  0x00007f82c9ef79db util_queue_thread_func (radeonsi_dri.so + 0xf79db)
                #4  0x00007f82c9f17527 impl_thrd_routine (radeonsi_dri.so + 0x117527)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89242:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82c9f175e9 cnd_wait (radeonsi_dri.so + 0x1175e9)
                #3  0x00007f82c9ef79db util_queue_thread_func (radeonsi_dri.so + 0xf79db)
                #4  0x00007f82c9f17527 impl_thrd_routine (radeonsi_dri.so + 0x117527)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89240:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82c9f175e9 cnd_wait (radeonsi_dri.so + 0x1175e9)
                #3  0x00007f82c9ef79db util_queue_thread_func (radeonsi_dri.so + 0xf79db)
                #4  0x00007f82c9f17527 impl_thrd_routine (radeonsi_dri.so + 0x117527)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89241:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82c9f175e9 cnd_wait (radeonsi_dri.so + 0x1175e9)
                #3  0x00007f82c9ef79db util_queue_thread_func (radeonsi_dri.so + 0xf79db)
                #4  0x00007f82c9f17527 impl_thrd_routine (radeonsi_dri.so + 0x117527)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89252:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89250:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82dc8eaa2b _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xeaa2b)
                #3  0x00007f82ddbb55fc _ZN17QFileInfoGatherer3runEv (libQt5Widgets.so.5 + 0x3b55fc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89256:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89253:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89259:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89251:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89236:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82dc8eaa2b _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xeaa2b)
                #3  0x00007f82d8d2d5fb _ZN15QtWaylandClient11EventThread3runEv (libQt5WaylandClient.so.5 + 0x7d5fb)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89264:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89238:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298c20 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc20)
                #2  0x00007f82c9f175e9 cnd_wait (radeonsi_dri.so + 0x1175e9)
                #3  0x00007f82c9ef79db util_queue_thread_func (radeonsi_dri.so + 0xf79db)
                #4  0x00007f82c9f17527 impl_thrd_routine (radeonsi_dri.so + 0x117527)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89258:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89266:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89265:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89235:
                #0  0x00007f82dc30ad1f __poll (libc.so.6 + 0x101d1f)
                #1  0x00007f82d951121f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6121f)
                #2  0x00007f82d95118ec g_main_context_iteration (libglib-2.0.so.0 + 0x618ec)
                #3  0x00007f82dcb45c86 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x345c86)
                #4  0x00007f82dcae86eb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2e86eb)
                #5  0x00007f82dc8e3663 _ZN7QThread4execEv (libQt5Core.so.5 + 0xe3663)
                #6  0x00007f82d8c347c7 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x197c7)
                #7  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #8  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #9  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89261:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89262:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89255:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89263:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89260:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89257:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                
                Stack trace of thread 89254:
                #0  0x00007f82dc2960ce __futex_abstimed_wait_common (libc.so.6 + 0x8d0ce)
                #1  0x00007f82dc298f45 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8ff45)
                #2  0x00007f82dc8ea9b0 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xea9b0)
                #3  0x00007f82dc8e85bc _ZN17QThreadPoolThread3runEv (libQt5Core.so.5 + 0xe85bc)
                #4  0x00007f82dc8e4aec _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe4aec)
                #5  0x00007f82dc299a42 start_thread (libc.so.6 + 0x90a42)
                #6  0x00007f82dc31905c __clone3 (libc.so.6 + 0x11005c)
                ELF object binary architecture: AMD x86-64

```
