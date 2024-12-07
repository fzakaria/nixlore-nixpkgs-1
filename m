From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xwayland "ninja: fatal: posix_spawn: No such file or directory"
Date: Sat, 07 Dec 2024 11:03:57 +0000
Message-ID: <355482.c2525072764@nixpkgs.nixlore.dev>
In-Reply-To: <355482@nixpkgs.nixlore.dev>
References: <355482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355482#issuecomment-2525072764
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for the `ninja`/`posix_spawn` error, but with `gnome-session` and `X11`.

Here is the full log from `nix log /nix/store/axqkh3da78m4biy60naa0lkxs80h6s75-gnome-session-47.0.1.drv^*` after the failed build with `24.11-small`:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/d4g5qilna5vl75iv3bxkacav2c9dhs5l-gnome-session-47.0.1.tar.xz
source root is gnome-session-47.0.1
setting SOURCE_DATE_EPOCH to timestamp 1726749415 of file gnome-session-47.0.1/tools/meson.build
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/d67mydh1rx99wh6p96vk68mza5hhdi32-fix-paths.patch
patching file gnome-session/gnome-session.in
Hunk #1 succeeded at 7 with fuzz 2 (offset 3 lines).
patching file gnome-session/main.c
Hunk #1 succeeded at 216 (offset 1 line).
patching script interpreter paths in meson_post_install.py
meson_post_install.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1 --libdir=/nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/lib -->
The Meson build system
Version: 1.6.0
Source dir: /build/gnome-session-47.0.1
Build dir: /build/gnome-session-47.0.1/build
Build type: native build
Project name: gnome-session
Project version: 47.0.1
C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
C linker for the host machine: gcc ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/16h31npnbgpkhxp1041dsifiklbw4mpr-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gio-2.0 found: YES 2.82.1
Run-time dependency glib-2.0 found: YES 2.82.1
Run-time dependency gtk+-3.0 found: YES 3.24.43
Run-time dependency ice found: YES 1.1.1
Run-time dependency sm found: YES 1.2.4
Run-time dependency x11 found: YES 1.8.10
Run-time dependency gnome-desktop-3.0 found: YES 44.1
Run-time dependency json-glib-1.0 found: YES 1.10.0
Run-time dependency xtrans found: YES 1.5.1
Run-time dependency gio-unix-2.0 found: YES 2.82.1
Run-time dependency systemd found: YES 256
Run-time dependency libsystemd found: YES 256
Configuring config.h using configuration
Configuring gnome-session using configuration
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/gdbus-codegen)
Run-time dependency egl found: YES 1.5
Run-time dependency glesv2 found: YES 3.2
Run-time dependency gl found: YES 1.2
Run-time dependency epoxy found: YES 1.5.10
Run-time dependency xcomposite found: YES 0.4.6
Configuring gnome.desktop.in using configuration
Program msgfmt found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/msgfmt)
Configuring gnome-wayland.desktop.in using configuration
Configuring gnome-xorg.desktop.in using configuration
Configuring gnome.session.desktop.in using configuration
Configuring gnome-dummy.session.desktop.in using configuration
Configuring gnome-session-manager@.service using configuration
Configuring gnome-session-signal-init.service using configuration
Configuring gnome-session-restart-dbus.service using configuration
Configuring gnome-session-monitor.service using configuration
Configuring gnome-session-failed.service using configuration
Configuring gnome.session.conf using configuration
Program xsltproc found: YES (/nix/store/xln09r439mc42wdgsc43nr4yg69ndmfl-libxslt-1.1.42-bin/bin/xsltproc)
Configuring gnome-session.xml using configuration
Program xmlto found: YES (/nix/store/i79m0226lvfgi1f539a3wh1k3ch5aizy-xmlto-0.0.29/bin/xmlto)
Program xsltproc found: YES (/nix/store/xln09r439mc42wdgsc43nr4yg69ndmfl-libxslt-1.1.42-bin/bin/xsltproc)
Program msginit found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/msginit)
Program msgmerge found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/msgmerge)
Program xgettext found: YES (/nix/store/v34vi1nqnkdbk8lydckhcn9zar100pmf-gettext-0.21.1/bin/xgettext)
Dependency gio-2.0 found: YES 2.82.1 (cached)
Program /nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile-schemas found: YES (/nix/store/g8psrwxldnl8hnksf0rind77ja4pjwxc-glib-2.82.1-dev/bin/glib-compile>
Build targets in project: 152

gnome-session 47.0.1

  Directories
    prefix                  : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1
    datadir                 : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/share
    bindir                  : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/bin
    libexecdir              : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/libexec
    localedir               : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/share/locale
    mandir                  : share/man
    sysconfdir              : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/etc
    pkgdatadir              : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/share/gnome-session

  Build Options
    Debug mode              : false
    Use *_DISABLE_DEPRECATED: false
    Build Docbook           : true
    Build manpages          : true
    Systemd Units Directory : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/lib/systemd/user
    Session Selector Enabled: false

  User defined options
    auto_features           : enabled
    bindir                  : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/bin
    buildtype               : plain
    includedir              : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/include
    infodir                 : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/share/info
    libdir                  : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/lib
    libexecdir              : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/libexec
    localedir               : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/share/locale
    mandir                  : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/share/man
    prefix                  : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1
    sbindir                 : /nix/store/zr8vnrk21ci8az7nladg85qvxm09iqyv-gnome-session-47.0.1/sbin
    wrap_mode               : nodownload

Found ninja-1.12.1 at /nix/store/s2lws03pga0vyq84kfa6h041n8csbg4p-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j3
ninja: fatal: posix_spawn: No such file or directory
```

BR!

----

**Update, 1 day later:** Now all errors are gone and i can run `nixos-rebuild` again …
