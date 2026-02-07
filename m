From: "paperluigis" <paperluigis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: argument list too long (error 7)
Date: Sat, 07 Feb 2026 10:28:17 +0000
Message-ID: <319321.c3864110247@nixpkgs.nixlore.dev>
In-Reply-To: <319321@nixpkgs.nixlore.dev>
References: <319321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319321#issuecomment-3864110247
X-GitHub-Login: paperluigis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm also getting this issue in arch linux, so maybe it's not a nix-specific issue? this mostly happens with gtk apps, including `xdg-desktop-portal-gtk`, `qalculate-gtk` and `pcmanfm`:
```
lucent@lunaria % qalculate-gtk

(qalculate-gtk:177771): Gtk-WARNING **: 15:25:54.983: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/Adwaita/scalable/status/image-missing.svg: Could not spawn `"bwrap" "--unshare-all" "--die-with-parent" "--chdir" "/" "--ro-bind" "/usr" "/usr" "--dev" "/dev" "--ro-bind-try" "/etc/ld.so.cache" "/etc/ld.so.cache" "--ro-bind-try" "/nix/store" "/nix/store" "--tmpfs" "/tmp-home" "--tmpfs" "/tmp-run" "--clearenv" "--setenv" "HOME" "/tmp-home" "--setenv" "XDG_RUNTIME_DIR" "/tmp-run" "--setenv" "XDG_RUNTIME_DIR" "/run/user/1000" "--symlink" "/usr/lib" "/lib64" "--symlink" "/usr/lib" "/lib" "--ro-bind-try" "/etc/fonts/conf.d" "/etc/fonts/conf.d" "--ro-bind-try" "/etc/fonts/fonts.conf" "/etc/fonts/fonts.conf" "--ro-bind-try" "/home/lucent/.cache/fontconfig" "/home/lucent/.cache/fontconfig" "--ro-bind-try" "/home/lucent/.local/share/fonts" "/home/lucent/.local/share/fonts" "--ro-bind-try" "/var/cache/fontconfig" "/var/cache/fontconfig" "--bind-try" "/home/lucent/.cache/glycin/usr/lib/glycin-loaders/2+/glycin-svg" "/home/lucent/.cache/glycin/usr/lib/glycin-loaders/2+/glycin-svg" "--setenv" "XDG_CACHE_HOME" "/home/lucent/.cache/glycin/usr/lib/glycin-loaders/2+/glycin-svg" "--seccomp" "26" "/usr/lib/glycin-loaders/2+/glycin-svg" "--dbus-fd" "25"`: Argument list too long (os error 7) (gdk-pixbuf-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/Adwaita/scalable/status/image-missing.svg: Could not spawn `"bwrap" "--unshare-all" "--die-with-parent" "--chdir" "/" "--ro-bind" "/usr" "/usr" "--dev" "/dev" "--ro-bind-try" "/etc/ld.so.cache" "/etc/ld.so.cache" "--ro-bind-try" "/nix/store" "/nix/store" "--tmpfs" "/tmp-home" "--tmpfs" "/tmp-run" "--clearenv" "--setenv" "HOME" "/tmp-home" "--setenv" "XDG_RUNTIME_DIR" "/tmp-run" "--setenv" "XDG_RUNTIME_DIR" "/run/user/1000" "--symlink" "/usr/lib" "/lib64" "--symlink" "/usr/lib" "/lib" "--ro-bind-try" "/etc/fonts/conf.d" "/etc/fonts/conf.d" "--ro-bind-try" "/etc/fonts/fonts.conf" "/etc/fonts/fonts.conf" "--ro-bind-try" "/home/lucent/.cache/fontconfig" "/home/lucent/.cache/fontconfig" "--ro-bind-try" "/home/lucent/.local/share/fonts" "/home/lucent/.local/share/fonts" "--ro-bind-try" "/var/cache/fontconfig" "/var/cache/fontconfig" "--bind-try" "/home/lucent/.cache/glycin/usr/lib/glycin-loaders/2+/glycin-svg" "/home/lucent/.cache/glycin/usr/lib/glycin-loaders/2+/glycin-svg" "--setenv" "XDG_CACHE_HOME" "/home/lucent/.cache/glycin/usr/lib/glycin-loaders/2+/glycin-svg" "--seccomp" "26" "/usr/lib/glycin-loaders/2+/glycin-svg" "--dbus-fd" "25"`: Argument list too long (os error 7) (gdk-pixbuf-error-quark, 0)
[1]    177771 IOT instruction (core dumped)  qalculate-gtk
```

```
[pid 178684] execve("/usr/bin/bwrap", ["bwrap", "--unshare-all", "--die-with-parent", "--chdir", "/", "--ro-bind", "/usr", "/usr", "--dev", "/dev", "--ro-bind-try", "/etc/ld.so.cache", "/etc/ld.so.cache", "--ro-bind-try", "/nix/store", "/nix/store", "--tmpfs", "/tmp-home", "--tmpfs", "/tmp-run", "--clearenv", "--setenv", "HOME", "/tmp-home", "--setenv", "XDG_RUNTIME_DIR", "/tmp-run", "--setenv", "XDG_RUNTIME_DIR", "/run/user/1000", "--symlink", "/usr/lib", ...], 0x7ffe5a411198 /* 72 vars */) = -1 E2BIG (Argument list too long)
```
