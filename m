From: "johanneskastl" <johanneskastl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tokodon crashes with "Could not initialize GLX" and dumps a core
Date: Sat, 09 Nov 2024 21:08:29 +0000
Message-ID: <354850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354850
X-GitHub-Login: johanneskastl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My home-manager configuration files installs the `kdePackages.tokodon` package. This seems to work on NixOS 24.05, but fails on Fedora Kinoite 41.

Not sure if this is due to a mismatch between Fedora using Plasma 6.1 and NixOS using 6.0?

The journal contains the following error:
```
ov 09 21:58:53 sisu systemd[1500]: Started app-org.kde.tokodon@autostart.service - Tokodon.
Nov 09 21:58:56 sisu tokodon[2210]: qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
Nov 09 21:58:56 sisu tokodon[2210]: qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, bl>
Nov 09 21:58:56 sisu tokodon[2210]: qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, bl>
Nov 09 21:58:56 sisu tokodon[2210]: Could not initialize GLX
Nov 09 21:58:57 sisu systemd-coredump[2782]: [🡕] Process 2210 (.tokodon-wrappe) of user 1000 dumped core.
                                             
                                             Module libxcb-glx.so.0 without build-id.
                                             Module libqxcb-glx-integration.so without build-id.
                                             Module libdeflate.so.0 without build-id.
[...]
                                             Stack trace of thread 2210:
                                             #0  0x00007f0d748a2efc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                                             #1  0x00007f0d74852e86 raise (libc.so.6 + 0x3fe86)
                                             #2  0x00007f0d7483b935 abort (libc.so.6 + 0x28935)
                                             #3  0x00007f0d74ec2c9c _Z6qAbortv (libQt6Core.so.6 + 0xc2c9c)
                                             #4  0x00007f0d74f0b4fe _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x10b4fe)
                                             #5  0x00007f0d74ec3a93 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xc3a93)
                                             #6  0x00007f0d58ca6b74 _ZN11QGLXContextC2EP9_XDisplayP10QXcbScreenRK14QSurfaceFormatP22QPlatformOpenGLContext.cold (libqxcb-glx-integration.so + 0x9b74)
                                             #7  0x00007f0d58caa52b _ZNK18QXcbGlxIntegration27createPlatformOpenGLContextEP14QOpenGLContext (libqxcb-glx-integration.so + 0xd52b)
                                             #8  0x00007f0d75b5910f _ZN14QOpenGLContext6createEv (libQt6Gui.so.6 + 0x55910f)
                                             #9  0x00007f0d4456aafe _ZN15QtWebEngineCore10initializeEv (libQt6WebEngineCore.so.6 + 0x4d6aafe)
                                             #10 0x00007f0d74f86652 _Z14qAddPreRoutinePFvvE (libQt6Core.so.6 + 0x186652)
                                             #11 0x00007f0d7943008e call_init (ld-linux-x86-64.so.2 + 0x508e)
                                             #12 0x00007f0d7943017c _dl_init (ld-linux-x86-64.so.2 + 0x517c)
                                             #13 0x00007f0d7942c56e _dl_catch_exception (ld-linux-x86-64.so.2 + 0x156e)
                                             #14 0x00007f0d79436ae6 dl_open_worker (ld-linux-x86-64.so.2 + 0xbae6)
                                             #15 0x00007f0d7942c4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
                                             #16 0x00007f0d79436e5c _dl_open (ld-linux-x86-64.so.2 + 0xbe5c)
                                             #17 0x00007f0d7489d19c dlopen_doit (libc.so.6 + 0x8a19c)
                                             #18 0x00007f0d7942c4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
                                             #19 0x00007f0d7942c603 _dl_catch_error (ld-linux-x86-64.so.2 + 0x1603)
                                             #20 0x00007f0d7489cc97 _dlerror_run (libc.so.6 + 0x89c97)
                                             #21 0x00007f0d7489d251 dlopen@GLIBC_2.2.5 (libc.so.6 + 0x8a251)
                                             #22 0x00007f0d7524ceb8 _ZN15QLibraryPrivate8load_sysEv (libQt6Core.so.6 + 0x44ceb8)
                                             #23 0x00007f0d752470c5 _ZN15QLibraryPrivate4loadEv (libQt6Core.so.6 + 0x4470c5)
                                             #24 0x00007f0d75247446 _ZN15QLibraryPrivate10loadPluginEv (libQt6Core.so.6 + 0x447446)
                                             #25 0x00007f0d75247878 _ZN15QLibraryPrivate14pluginInstanceEv (libQt6Core.so.6 + 0x447878)
                                             #26 0x00007f0d750005d9 _ZNK14QFactoryLoader8instanceEi (libQt6Core.so.6 + 0x2005d9)
                                             #27 0x00007f0d793bd6ac _ZN15QWebViewFactory9getPluginEv (libQt6WebView.so.6 + 0xb6ac)
                                             #28 0x00007f0d793bba1d _ZL14initializeImplv (libQt6WebView.so.6 + 0x9a1d)
                                             #29 0x00007f0d74f89d72 _ZN23QCoreApplicationPrivate4initEv (libQt6Core.so.6 + 0x189d72)
                                             #30 0x00007f0d757d3f3c _ZN22QGuiApplicationPrivate4initEv (libQt6Gui.so.6 + 0x1d3f3c)
                                             #31 0x00007f0d7619aaa9 _ZN19QApplicationPrivate4initEv (libQt6Widgets.so.6 + 0x19aaa9)
                                             #32 0x00000000004a7702 main (.tokodon-wrapped + 0xa7702)
                                             #33 0x00007f0d7483d10e __libc_start_call_main (libc.so.6 + 0x2a10e)
                                             #34 0x00007f0d7483d1c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
                                             #35 0x00000000005bb1d5 _start (.tokodon-wrapped + 0x1bb1d5)
                                             Stack trace of thread 2648:
                                             #0  0x00007f0d7490f62f __poll (libc.so.6 + 0xfc62f)
                                             #1  0x00007f0d72313d6a _xcb_conn_wait (libxcb.so.1 + 0xdd6a)
                                             #2  0x00007f0d723160ca xcb_wait_for_event (libxcb.so.1 + 0x100ca)
                                             #3  0x00007f0d693b6a10 _ZN14QXcbEventQueue3runEv (libQt6XcbQpa.so.6 + 0x5ca10)
                                             #4  0x00007f0d7512d5f1 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x32d5f1)
                                             #5  0x00007f0d748a1272 start_thread (libc.so.6 + 0x8e272)
                                             #6  0x00007f0d7491cdec __clone3 (libc.so.6 + 0x109dec)
                                             
                                             Stack trace of thread 2641:
                                             #0  0x00007f0d7490f62f __poll (libc.so.6 + 0xfc62f)
                                             #1  0x00007f0d70123f2f g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x5ef2f)
                                             #2  0x00007f0d701245cc g_main_context_iteration (libglib-2.0.so.0 + 0x5f5cc)
                                             #3  0x00007f0d7524eb5c _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x44eb5c)
                                             #4  0x00007f0d74f8eac3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x18eac3)
                                             #5  0x00007f0d75094865 _ZN7QThread4execEv (libQt6Core.so.6 + 0x294865)
                                             #6  0x00007f0d778ebfea _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x3dfea)
                                             #7  0x00007f0d7512d5f1 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x32d5f1)
                                             #8  0x00007f0d748a1272 start_thread (libc.so.6 + 0x8e272)
                                             #9  0x00007f0d7491cdec __clone3 (libc.so.6 + 0x109dec)
                                             ELF object binary architecture: AMD x86-64

```
### Metadata
```
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/ixg80593z3zhcyarhaz4kk4cw6cqxafz-nix-info
copying path '/nix/store/ixg80593z3zhcyarhaz4kk4cw6cqxafz-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.6-300.fc41.x86_64, Fedora Linux, 41.20241109.0 (Kinoite), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/var/home/<redacted>/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354850
