From: "aspiringLich" <aspiringLich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prismlauncher`: segfault on launch
Date: Wed, 21 May 2025 18:36:37 +0000
Message-ID: <399800.c2898884920@nixpkgs.nixlore.dev>
In-Reply-To: <399800@nixpkgs.nixlore.dev>
References: <399800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399800#issuecomment-2898884920
X-GitHub-Login: aspiringLich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! I think this is the right thing.

It looks like... something with themes? Which is what I could surmise from the original log. Dunno. I should also note that both the unstable versions of `prismlauncher` and `prismlauncher-unwrapped` *seemed* to crash in the same way.
```
~ via ❄  impure (shell) 
➜  coredumpctl debug prismlauncher
           PID: 23656 (prismlauncher)
           UID: 1000 (mainusr)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Tue 2025-05-20 20:17:25 EDT (18h ago)
  Command Line: /run/current-system/sw/bin/prismlauncher
    Executable: /nix/store/2b61wnpw6fbdci5fac8yj2f8bcr38b81-prismlauncher-unwrapped-9.4/bin/prismlauncher
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.prismlauncher.PrismLauncher@82f3b02fc63140519ca1439d60d9dfa8.service
          Unit: user@1000.service
     User Unit: app-org.prismlauncher.PrismLauncher@82f3b02fc63140519ca1439d60d9dfa8.service
         Slice: user-1000.slice
     Owner UID: 1000 (mainusr)
       Boot ID: 90e13c020a26417db3d6258d994b6a22
    Machine ID: 0c66377e2330466cb63900965167be6a
      Hostname: amitofu
       Storage: /var/lib/systemd/coredump/core.prismlauncher.1000.90e13c020a26417db3d6258d994b6a22.23656.1747786645000000.zst (present)
  Size on Disk: 1.4M
       Message: Process 23656 (prismlauncher) of user 1000 dumped core.
                
                Module libxcb-util.so.1 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libX11-xcb.so.1 without build-id.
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
                Module libunistring.so.5 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libduktape.so.207 without build-id.
                Module libgomp.so.1 without build-id.
                Module libcap.so.2 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libxcb.so.1 without build-id.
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
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libX11.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libvulkan.so without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libcmark.so.0.31.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libquazip1-qt6.so.1.5.0 without build-id.
                Module libtomlplusplus.so.3 without build-id.
                Module libz.so.1 without build-id.
                Module prismlauncher without build-id.
                Stack trace of thread 23656:
                #0  0x000055c2fd09b9ab _ZN11SystemThemeC1ERK7QStringRK8QPaletteb (prismlauncher + 0x6709ab)
                #1  0x000055c2fcc92093 _ZN12ThemeManager17initializeWidgetsEv (prismlauncher + 0x267093)
                #2  0x000055c2fcc9571a _ZN12ThemeManagerC1Ev (prismlauncher + 0x26a71a)
                #3  0x000055c2fcc3af6b _ZN11ApplicationC1ERiPPc (prismlauncher + 0x20ff6b)
                #4  0x000055c2fcbc8ef3 main (prismlauncher + 0x19def3)
                #5  0x00007f616622a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                #6  0x00007f616622a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                #7  0x000055c2fcc25d25 _start (prismlauncher + 0x1fad25)
                
                Stack trace of thread 23658:
                #0  0x00007f616630d80f __poll (libc.so.6 + 0x10d80f)
                #1  0x00007f6162df1dc2 _xcb_conn_wait (libxcb.so.1 + 0xddc2)
                #2  0x00007f6162df3eba xcb_wait_for_event (libxcb.so.1 + 0xfeba)
                #3  0x00007f6154797b08 _ZN14QXcbEventQueue3runEv (libQt6XcbQpa.so.6 + 0x64b08)
                #4  0x00007f6166d823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #5  0x00007f6166297e63 start_thread (libc.so.6 + 0x97e63)
                #6  0x00007f616631bdbc __clone3 (libc.so.6 + 0x11bdbc)
                
                Stack trace of thread 23657:
                #0  0x00007f616630de0e ppoll (libc.so.6 + 0x10de0e)
                #1  0x00007f616650c37b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6337b)
                #2  0x00007f616650cabc g_main_context_iteration (libglib-2.0.so.0 + 0x63abc)
                #3  0x00007f6166ec39a3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4c39a3)
                #4  0x00007f6166bc0beb _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c0beb)
                #5  0x00007f6166ce0710 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e0710)
                #6  0x00007f6165366cde _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x41cde)
                #7  0x00007f6166d823b2 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3823b2)
                #8  0x00007f6166297e63 start_thread (libc.so.6 + 0x97e63)
                #9  0x00007f616631bdbc __clone3 (libc.so.6 + 0x11bdbc)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 15.2
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/2b61wnpw6fbdci5fac8yj2f8bcr38b81-prismlauncher-unwrapped-9.4/bin/prismlauncher...
(No debugging symbols found in /nix/store/2b61wnpw6fbdci5fac8yj2f8bcr38b81-prismlauncher-unwrapped-9.4/bin/prismlauncher)

warning: Can't open file /memfd:sljit (deleted) during file-backed mapping note processing
[New LWP 23656]
[New LWP 23658]
[New LWP 23657]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/p9kdj55g5l39nbrxpjyz5wc1m0s7rzsx-glibc-2.40-66/lib/libthread_db.so.1".
Core was generated by `/run/current-system/sw/bin/prismlauncher'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x000055c2fd09b9ab in SystemTheme::SystemTheme(QString const&, QPalette const&, bool) ()
[Current thread is 1 (Thread 0x7f61625f8a40 (LWP 23656))]
warning: File "/nix/store/gv7z0km39q3fgzavpic8vrl7smh5n2w6-gcc-14.2.1.20250322-lib/lib/libstdc++.so.6.0.33-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/w47x7y9xjgq7n3171ckg722ddwf2pi3v-gcc-13.3.0-lib".
--Type <RET> for more, q to quit, c to continue without paging--
```
