From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie-desktop: Backport fix for Vala 0.56.18
Date: Sat, 08 Mar 2025 19:50:18 +0000
Message-ID: <388241.c2708465674@nixpkgs.nixlore.dev>
In-Reply-To: <388241@nixpkgs.nixlore.dev>
References: <388241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388241#issuecomment-2708465674
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the diff you supplied, this still fails on my (aarch64-linux) machine

```
budgie-desktop> [59/478] Compiling Vala source src/plugin/panel/budgie-1.0.vapi ../src/lib/animation.vala ../src/lib/toplevel.vala ../src/lib/shadow.vala ../src/lib/manager.vala ../src/lib/notification.vala
budgie-desktop> FAILED: src/lib/libbudgie-private.so.0.0.0.p/animation.c src/lib/libbudgie-private.so.0.0.0.p/toplevel.c src/lib/libbudgie-private.so.0.0.0.p/shadow.c src/lib/libbudgie-private.so.0.0.0.p/manager.c src/lib/libbudgie-private.so.0.0.0.p/notification.c src/lib/budgie-private.h src/lib/budgie-private.vapi
budgie-desktop> valac -C -D WITH_HIBERNATE -D with_libuuid_time_safe -D WITH_BLUETOOTH --pkg gtk+-3.0 --pkg gio-unix-2.0 --pkg libpeas-1.0 --color=always --directory src/lib/libbudgie-private.so.0.0.0.p --basedir ../src/lib --library budgie-private --header src/lib/budgie-private.h --vapi ../budgie-private.vapi --pkg gio-unix-2.0 --pkg gtk+-3.0 --pkg libpeas-1.0 src/plugin/panel/budgie-1.0.vapi ../src/lib/animation.vala ../src/lib/toplevel.vala ../src/lib/shadow.vala ../src/lib/manager.vala ../src/lib/notification.vala
budgie-desktop> ../src/lib/animation.vala:31.2-31.37: error: Compact class `Budgie.Animation' cannot inherit from non-compact class `GLib.Object'
budgie-desktop>    31 |         public class Animation : GLib.Object {
budgie-desktop>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
budgie-desktop> ../src/lib/toplevel.vala:100.42-100.57: warning: `Gdk.Screen.get_width' has been deprecated since 3.22
budgie-desktop>   100 |                                 struts[Struts.RIGHT] = (panel_size + screen.get_width() - primary_monitor_rect.x - primary_monitor_rect.width) * scale;
budgie-desktop>       |                                                                      ^~~~~~~~~~~~~~~~
budgie-desktop> ../src/lib/toplevel.vala:106.43-106.59: warning: `Gdk.Screen.get_height' has been deprecated since 3.22
budgie-desktop>   106 |                                 struts[Struts.BOTTOM] = (panel_size + screen.get_height() - primary_monitor_rect.y - primary_monitor_rect.height) * scale;
budgie-desktop>       |                                                                       ^~~~~~~~~~~~~~~~~
budgie-desktop> Compilation failed: 1 error(s), 2 warning(s)
budgie-desktop> [60/478] Compiling C object src/appindexer/libbudgie-appindexer.so.0.0.0.p/meson-generated_AppIndex.c.o
budgie-desktop> [61/478] Compiling C object src/appindexer/libbudgie-appindexer.so.0.0.0.p/meson-generated_Category.c.o
budgie-desktop> [62/478] Compiling C object src/appindexer/libbudgie-appindexer.so.0.0.0.p/meson-generated_Application.c.o
```
