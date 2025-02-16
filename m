From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib_4: 4.5.5 -> 4.6
Date: Sun, 16 Feb 2025 22:35:03 +0000
Message-ID: <372230.c2661651294@nixpkgs.nixlore.dev>
In-Reply-To: <372230@nixpkgs.nixlore.dev>
References: <372230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372230#issuecomment-2661651294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to be a regression from this PR

```
grig> make[2]: Entering directory '/build/source/src'
grig>   CC       main.o
grig> In file included from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkobject.h:37,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwidget.h:36,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkcontainer.h:35,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkbin.h:35,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkwindow.h:36,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkdialog.h:35,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkaboutdialog.h:32,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:33,
grig>                  from main.c:43:
grig> /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktypeutils.h:236:1: warning: 'GTypeDebugFlags' is deprecated [-Wdeprecated-declarations]
grig>   236 | void            gtk_type_init   (GTypeDebugFlags    debug_flags);
grig>       | ^~~~
grig> In file included from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gobject/gobject.h:26,
grig>                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gobject/gbinding.h:31,
grig>                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/glib-object.h:24,
grig>                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gio/gioenums.h:30,
grig>                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gio/giotypes.h:30,
grig>                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gio/gio.h:28,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gdk/gdk.h:32,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:32:
grig> /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gobject/gtype.h:725:1: note: declared here
grig>   725 | {
grig>       | ^
grig> In file included from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolitem.h:31,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktoolbutton.h:30,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtkmenutoolbutton.h:30,
grig>                  from /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtk.h:126:
grig> /nix/store/6h3sp5hy57jv97bm528d53z6jfhybkvp-gtk+-2.24.33-dev/include/gtk-2.0/gtk/gtktooltips.h:73:3: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
grig>    73 |   GTimeVal last_popdown;
grig>       |   ^~~~~~~~
grig> In file included from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/glib/galloca.h:34,
grig>                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/glib.h:32,
grig>                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gobject/gbinding.h:30:
grig> /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/glib/gtypes.h:580:8: note: declared here
grig>   580 | struct _GTimeVal
grig>       |        ^~~~~~~~~
grig> main.c: In function 'grig_list_rigs':
grig> main.c:681:27: error: passing argument 1 of 'rig_list_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
grig>   681 |         rig_list_foreach (grig_list_add, (void *) array);
grig>       |                           ^~~~~~~~~~~~~
grig>       |                           |
grig>       |                           gint (*)(const struct rig_caps *, void *) {aka int (*)(const struct rig_caps *, void *)}
grig> In file included from main.c:45:
grig> /nix/store/ssjpyskf4fkbc5379ca4g790xnrzyh6j-hamlib-4.6/include/hamlib/rig.h:3792:18: note: expected 'int (*)(struct rig_caps *, void *)' but argument is of type 'gint (*)(const struct rig_caps *, void *)' {aka 'int (*)(const struct rig_caps *, void *)'}
grig>  3792 | rig_list_foreach HAMLIB_PARAMS((int (*cfunc)(struct rig_caps *, rig_ptr_t),
grig>       |                  ^~~~~~~~~~~~~
grig> make[2]: *** [Makefile:535: main.o] Error 1
grig> make[2]: Leaving directory '/build/source/src'
grig> make[1]: *** [Makefile:491: all-recursive] Error 1
grig> make[1]: Leaving directory '/build/source'
grig> make: *** [Makefile:400: all] Error 2
```
