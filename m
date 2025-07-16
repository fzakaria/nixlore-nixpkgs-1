From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: temporarily disable libavif support due to broken cmake files
Date: Wed, 16 Jul 2025 19:39:47 +0000
Message-ID: <425447.c3080035185@nixpkgs.nixlore.dev>
In-Reply-To: <425447@nixpkgs.nixlore.dev>
References: <425447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425447#issuecomment-3080035185
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be another issue, too:
```
darktable> warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
darktable> [449/938] Building C object nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/CMakeFiles/lib_darktable.dir/gui/preferences.c.o
darktable> FAILED: nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/CMakeFiles/lib_darktable.dir/gui/preferences.c.o
darktable> /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/gcc -DDT_HAVE_SIGNAL_TRACE -DGDK_DISABLE_DEPRECATED -DGDK_VERSION_MIN_REQUIRED=GDK_VERSION_3_24 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_MIN_REQUIRED -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DGTK_DISABLE_DEPRECATED -DGTK_DISABLE_SINGLE_INCLUDES -DHAVE_BUILTIN_CPU_SUPPORTS -DHAVE_CONFIG_H -DHAVE_GMIC -DHAVE_GPHOTO2 -DHAVE_GRAPHICSMAGICK -DHAVE_ICU -DHAVE_IMATH -DHAVE_ISO_CODES -DHAVE_KWALLET -DHAVE_LIBHEIF=1 -DHAVE_LIBJXL -DHAVE_LIBRAW=1 -DHAVE_LIBSECRET -DHAVE_LIBSHARPYUV=1 -DHAVE_MAP -DHAVE_OPENCL -DHAVE_OPENEXR -DHAVE_OPENJPEG -DHAVE_OSMGPSMAP_110_OR_NEWER -DHAVE_OSMGPSMAP_NEWER_THAN_110 -DHAVE_PRINT -DHAVE_VISIBILITY -DHAVE_WEBP -DLIBHEIF_EXPORTS -DLIBRAW_NODLL -DNATIVE_ARCH -DSQLITE_CORE -DSQLITE_ENABLE_ICU -DUSE_COLORDGTK -DUSE_LUA -D_RELEASE -D_XOPEN_SOURCE=700 -Dlib_darktable_EXPORTS -I/build/darktable-5.2.0/build/nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin -I/build/darktable-5.2.0/src -I/build/darktable-5.2.0/src/external/LuaAutoC -I/build/darktable-5.2.0/src/external/whereami/src -I/build/darktable-5.2.0/src/external/LibRaw -isystem /build/darktable-5.2.0/src/external -isystem /build/darktable-5.2.0/src/external/OpenCL -isystem /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0 -isystem /nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/glib-2.0/include -isystem /nix/store/09050l3isnxqyjbsn4qfbq190i6a85bx-gtk+3-3.24.49-dev/include/gtk-3.0 -isystem /nix/store/q3m95l0ifz2k41m6wvl65b6jm731nmcl-at-spi2-core-2.56.2-dev/include/atk-1.0 -isystem /nix/store/x6jyhpliqlaargpkmsrxp3k4fyzchhv5-cairo-1.18.4-dev/include/cairo -isystem /nix/store/sn4ric994isvp1ndp7cpv9zbzwacf2hi-freetype-2.13.3-dev/include/freetype2 -isystem /nix/store/0y0z99w8jjw8s8nw0xxm830jdx6zw3l1-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -isystem /nix/store/wg83sgg3260ykdydvmqrmn3k6n6qfvqq-pango-1.56.3-dev/include/pango-1.0 -isystem /nix/store/czcbagnihf1f0fgh1jknw1kawjyswa3w-harfbuzz-11.2.1-dev/include/harfbuzz -isystem /nix/store/j2gi38k4h3hr2mrqaqisv774p2kypyqm-libxml2-2.14.4-unstable-2025-06-20-dev/include/libxml2 -isystem /nix/store/pvfn6qvlr1y5yv7ncmm2iflf0pbb460g-lensfun-0.3.4/include/lensfun -isystem /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/gio-unix-2.0 -isystem /nix/store/gl3lkvlsraagawlvmapn310w2cknrwcv-librsvg-2.60.0-dev/include/librsvg-2.0 -isystem /nix/store/zz73nj96wmlgxjj31qbh72j1nw1r3ibs-json-glib-1.10.6-dev/include/json-glib-1.0 -isystem /nix/store/f4c7qzni13hq507qra8ji4wi3kdsm15w-openjpeg-2.5.2-dev/include/openjpeg-2.5 -isystem /nix/store/wca4ypf12y0iga3haaqnbnj66cjdq3pv-libsecret-0.21.7-dev/include/libsecret-1 -isystem /nix/store/9jlw7vww5h9siwxc67s98m5kqblfzpbn-graphicsmagick-1.3.45/include/GraphicsMagick -isystem /nix/store/irabwncbjba1js6fz22gpi01gdkq7ddy-osm-gps-map-1.2.0-dev/include/osmgpsmap-1.0 -isystem /nix/store/d1qy511v3hrwhiizkd8dh0b4sagxc2w8-colord-1.4.6-dev/include/colord-1 -isystem /nix/store/ww346dxb216ldv71bm9106mrrmn4dmmb-colord-gtk-0.3.1-dev/include/colord-1 -isystem /nix/store/jgzsvijls1pvz3gfzkgn2m1wms8878k6-imath-3.1.12/include/Imath -isystem /nix/store/4vfdvyilmhx6i4i688q9qx1cg2qr5kws-openexr-3.3.4-dev/include/OpenEXR -Wall -Wformat -Wformat-security -Wshadow -Wtype-limits -Wvla -Wold-style-declaration -Wmaybe-uninitialized -Wno-unknown-pragmas -Wno-error=varargs -Wno-format-truncation -Wno-error=address-of-packed-member -fopenmp -march=native -msse2 -g -mfpmath=sse -O3 -DNDEBUG -O3 -ffast-math -fno-finite-math-only -fexpensive-optimizations -std=c99 -fPIC -MD -MT nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/CMakeFiles/lib_darktable.dir/gui/preferences.c.o -MF nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/CMakeFiles/lib_darktable.dir/gui/preferences.c.o.d -o nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/CMakeFiles/lib_darktable.dir/gui/preferences.c.o -c /build/darktable-5.2.0/src/gui/preferences.c
darktable> warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
darktable> In file included from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gobject/gobject.h:30,
darktable>                  from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gobject/gbinding.h:31,
darktable>                  from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/glib-object.h:24,
darktable>                  from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gio/gioenums.h:30,
darktable>                  from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gio/giotypes.h:30,
darktable>                  from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gio/gio.h:28,
darktable>                  from /nix/store/09050l3isnxqyjbsn4qfbq190i6a85bx-gtk+3-3.24.49-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28,
darktable>                  from /nix/store/09050l3isnxqyjbsn4qfbq190i6a85bx-gtk+3-3.24.49-dev/include/gtk-3.0/gdk/gdk.h:32,
darktable>                  from /nix/store/09050l3isnxqyjbsn4qfbq190i6a85bx-gtk+3-3.24.49-dev/include/gtk-3.0/gtk/gtk.h:30,
darktable>                  from /build/darktable-5.2.0/src/common/utility.h:21,
darktable>                  from /build/darktable-5.2.0/src/common/darktable.h:46,
darktable>                  from /build/darktable-5.2.0/src/common/colorlabels.h:21,
darktable>                  from /build/darktable-5.2.0/src/bauhaus/bauhaus.h:23,
darktable>                  from /build/darktable-5.2.0/src/gui/preferences.c:22:
darktable> /build/darktable-5.2.0/build/nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/preferences_gen.h: In function 'init_tab_generated':
darktable> /build/darktable-5.2.0/build/nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/preferences_gen.h:4365:62: error: 'preferences_changed_callback_id325' undeclared (first use in this function); did you mean 'preferences_changed_callback_id324'?
darktable>  4365 |     g_signal_connect(G_OBJECT(widget), "changed", G_CALLBACK(preferences_changed_callback_id325), labdef);
darktable>       |                                                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
darktable> /build/darktable-5.2.0/build/nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/preferences_gen.h:4365:62: note: each undeclared identifier is reported only once for each function it appears in
darktable> /build/darktable-5.2.0/build/nix/store/qdpwg745nkih5gvvhjlrqj7q38nyy65a-darktable-5.2.0/bin/preferences_gen.h:4366:63: error: 'preferences_response_callback_id326' undeclared (first use in this function); did you mean 'preferences_response_callback_id126'?
darktable>  4366 |     g_signal_connect(G_OBJECT(dialog), "response", G_CALLBACK(preferences_response_callback_id326), widget);
d
[...]
```
