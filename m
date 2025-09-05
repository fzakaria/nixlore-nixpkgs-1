From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Fri, 05 Sep 2025 23:02:13 +0000
Message-ID: <371556.c3259975728@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3259975728
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to be a common issue among may GTK packages around here:

- https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2FError+71+%28Protocol+error%29+dispatching+to+Wayland+display.%2F&type=issues

Taking a peek at the shared libs linked by the debian binary:
```
~/D/w/u/bin> ldd wifiman-desktop
        linux-vdso.so.1
        libwebkit2gtk-4.1.so.0
        libgtk-3.so.0
        libgdk-3.so.0
        libpango-1.0.so.0
        libcairo-gobject.so.2
        libcairo.so.2
        libgdk_pixbuf-2.0.so.0
        libsoup-3.0.so.0
        libgio-2.0.so.0
        libjavascriptcoregtk-4.1.so.0
        libgobject-2.0.so.0
        libglib-2.0.so.0
        libgcc_s.so.1
        libm.so.6
        libc.so.6
        /lib64/ld-linux-x86-64.so.2
```
I tweaked my nix-ld config to add the listed shared libs:
```nix
  programs.nix-ld = {
    enable = true;
    libraries = lib.mkAfter (pkgs.steam-run.args.multiPkgs pkgs ++ (with pkgs; [
      cairo
      gdk-pixbuf
      glib
      glib-networking
      gtk3
      libappindicator
      libsoup_3
      pango
      webkitgtk_4_1
    ]));
  };
```
And then tried all the various `GSK_RENDERER` options, but no luck:
```shell
~/D/w/u/bin> GSK_RENDERER=help , gtk4-demo

(gtk4-demo:138323): Gtk-WARNING **: 17:48:48.952: Unknown key gtk-modules in /home/ruffsl/.config/gtk-4.0/settings.ini
Supported arguments for GSK_RENDERER environment variable:
  broadway - Use the Broadway specific renderer
     cairo - Use the Cairo fallback renderer
    opengl - Use the OpenGL renderer
       ngl - Use the OpenGL renderer
        gl - Use the OpenGL renderer
    vulkan - Use the Vulkan renderer
      help - Print this help

The old OpenGL renderer has been removed in GTK 4.18, so using
GSK_RENDERER=gl will cause a warning and use the new OpenGL renderer.

Other arguments will cause a warning and be ignored.
** Message: 17:48:49.296: For syntax highlighting, install the “highlight” program
```
GSK_RENDERER combos
```shell                                                                                                                                                                           ~/D/w/u/bin> GSK_RENDERER=broadway ./wifiman-desktop
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2751x2636 at position (0, 0)
Gdk-Message: 17:49:40.328: Error 71 (Protocol error) dispatching to Wayland display.
~/D/w/u/bin> GSK_RENDERER=cairo ./wifiman-desktop
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2803x2735 at position (0, 0)
Gdk-Message: 17:49:48.984: Error 71 (Protocol error) dispatching to Wayland display.
~/D/w/u/bin> GSK_RENDERER=opengl ./wifiman-desktop
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2855x2834 at position (0, 0)
Gdk-Message: 17:49:58.007: Error 71 (Protocol error) dispatching to Wayland display.
~/D/w/u/bin> GSK_RENDERER=ngl ./wifiman-desktop
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2907x2933 at position (0, 0)
Gdk-Message: 17:50:06.887: Error 71 (Protocol error) dispatching to Wayland display.
~/D/w/u/bin> GSK_RENDERER=gl ./wifiman-desktop
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2959x3032 at position (0, 0)
Gdk-Message: 17:50:14.384: Error 71 (Protocol error) dispatching to Wayland display.
~/D/w/u/bin> GSK_RENDERER=vulkan ./wifiman-desktop
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 3011x3131 at position (0, 0)
Gdk-Message: 17:50:21.372: Error 71 (Protocol error) dispatching to Wayland display.
~/D/w/u/bin> GSK_RENDERER=help ./wifiman-desktop
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 3063x3230 at position (0, 0)
Gdk-Message: 17:50:40.429: Error 71 (Protocol error) dispatching to Wayland display.
```
