From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gtkd: move to by-name
Date: Sun, 08 Jun 2025 17:10:00 +0000
Message-ID: <415071.patch.b7076aed5d39@nixpkgs.nixlore.dev>
In-Reply-To: <415071@nixpkgs.nixlore.dev>
References: <415071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415071/commits/b7076aed5d39fcad5de6b438c98142eed79aff01
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkd/package.nix            | 165 ++++++++++++++++++++
 pkgs/by-name/gt/gtkd/paths.d                | 142 +++++++++++++++++
 pkgs/development/libraries/gtkd/default.nix | 164 -------------------
 pkgs/development/libraries/gtkd/paths.d     | 142 -----------------
 pkgs/top-level/all-packages.nix             |   2 -
 5 files changed, 307 insertions(+), 308 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtkd/package.nix
 create mode 100644 pkgs/by-name/gt/gtkd/paths.d
 delete mode 100644 pkgs/development/libraries/gtkd/default.nix
 delete mode 100644 pkgs/development/libraries/gtkd/paths.d

diff --git a/pkgs/by-name/gt/gtkd/package.nix b/pkgs/by-name/gt/gtkd/package.nix
new file mode 100644
index 000000000000..e57ae1cc6afa
--- /dev/null
+++ b/pkgs/by-name/gt/gtkd/package.nix
@@ -0,0 +1,165 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  atk,
+  cairo,
+  dcompiler ? ldc,
+  gdk-pixbuf,
+  gst_all_1,
+  ldc,
+  librsvg,
+  glib,
+  gtk3,
+  gtksourceview4,
+  libpeas,
+  pango,
+  pkg-config,
+  which,
+  vte,
+}:
+
+let
+  inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
+in
+stdenv.mkDerivation rec {
+  pname = "gtkd";
+  version = "3.10.0";
+
+  src = fetchzip {
+    url = "https://gtkd.org/Downloads/sources/GtkD-${version}.zip";
+    sha256 = "DEKVDexGyg/T3SdnnvRjaHq1LbDo8ekNslxKROpMCCE=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    dcompiler
+    pkg-config
+    which
+  ];
+  propagatedBuildInputs = [
+    atk
+    cairo
+    gdk-pixbuf
+    glib
+    gstreamer
+    gst-plugins-base
+    gtk3
+    gtksourceview4
+    libpeas
+    librsvg
+    pango
+    vte
+  ];
+
+  postPatch = ''
+    substituteAll ${./paths.d} generated/gtkd/gtkd/paths.d
+
+    substituteInPlace generated/gstreamer/gst/app/c/functions.d \
+      --replace libgstapp-1.0.so.0 ${gst-plugins-base}/lib/libgstapp-1.0.so.0 \
+      --replace libgstapp-1.0.0.dylib ${gst-plugins-base}/lib/libgstapp-1.0.0.dylib
+
+    substituteInPlace generated/gstreamer/gst/base/c/functions.d \
+      --replace libgstbase-1.0.so.0 ${gstreamer.out}/lib/libgstbase-1.0.so.0 \
+      --replace libgstbase-1.0.0.dylib ${gstreamer.out}/lib/libgstbase-1.0.0.dylib
+
+    substituteInPlace generated/gstreamer/gst/mpegts/c/functions.d \
+      --replace libgstmpegts-1.0.so.0 ${gst-plugins-bad.out}/lib/libgstmpegts-1.0.so.0 \
+      --replace libgstmpegts-1.0.0.dylib ${gst-plugins-bad.out}/lib/libgstmpegts-1.0.0.dylib
+
+    substituteInPlace generated/gstreamer/gstinterfaces/c/functions.d \
+      --replace libgstvideo-1.0.so.0 ${gst-plugins-base}/lib/libgstvideo-1.0.so.0 \
+      --replace libgstvideo-1.0.0.dylib ${gst-plugins-base}/lib/libgstvideo-1.0.0.dylib
+
+    substituteInPlace generated/gstreamer/gstreamer/c/functions.d \
+      --replace libgstreamer-1.0.so.0 ${gstreamer}/lib/libgstreamer-1.0.so.0 \
+      --replace libgstreamer-1.0.0.dylib ${gstreamer}/lib/libgstreamer-1.0.0.dylib
+
+    substituteInPlace generated/gtkd/atk/c/functions.d \
+      --replace libatk-1.0.so.0 ${atk}/lib/libatk-1.0.so.0 \
+      --replace libatk-1.0.0.dylib ${atk}/lib/libatk-1.0.0.dylib
+
+    substituteInPlace generated/gtkd/cairo/c/functions.d \
+      --replace libcairo.so.2 ${cairo}/lib/libcairo.so.2 \
+      --replace libcairo.dylib ${cairo}/lib/libcairo.dylib
+
+    substituteInPlace generated/gtkd/gdk/c/functions.d \
+      --replace libgdk-3.so.0 ${gtk3}/lib/libgdk-3.so.0 \
+      --replace libgdk-3.0.dylib ${gtk3}/lib/libgdk-3.0.dylib
+
+    substituteInPlace generated/gtkd/gdkpixbuf/c/functions.d \
+      --replace libgdk_pixbuf-2.0.so.0 ${gdk-pixbuf}/lib/libgdk_pixbuf-2.0.so.0 \
+      --replace libgdk_pixbuf-2.0.0.dylib ${gdk-pixbuf}/lib/libgdk_pixbuf-2.0.0.dylib
+
+    substituteInPlace generated/gtkd/gio/c/functions.d \
+      --replace libgio-2.0.so.0 ${glib.out}/lib/libgio-2.0.so.0 \
+      --replace libgio-2.0.0.dylib ${glib.out}/lib/libgio-2.0.0.dylib
+
+    substituteInPlace generated/gtkd/glib/c/functions.d \
+      --replace libglib-2.0.so.0 ${glib.out}/lib/libglib-2.0.so.0 \
+      --replace libgmodule-2.0.so.0 ${glib.out}/lib/libgmodule-2.0.so.0 \
+      --replace libgobject-2.0.so.0 ${glib.out}/lib/libgobject-2.0.so.0 \
+      --replace libglib-2.0.0.dylib ${glib.out}/lib/libglib-2.0.0.dylib \
+      --replace libgmodule-2.0.0.dylib ${glib.out}/lib/libgmodule-2.0.0.dylib \
+      --replace libgobject-2.0.0.dylib ${glib.out}/lib/libgobject-2.0.0.dylib
+
+    substituteInPlace generated/gtkd/gobject/c/functions.d \
+      --replace libgobject-2.0.so.0 ${glib.out}/lib/libgobject-2.0.so.0 \
+      --replace libgobject-2.0.0.dylib ${glib.out}/lib/libgobject-2.0.0.dylib
+
+    substituteInPlace generated/gtkd/gtk/c/functions.d \
+      --replace libgdk-3.so.0 ${gtk3}/lib/libgdk-3.so.0 \
+      --replace libgtk-3.so.0 ${gtk3}/lib/libgtk-3.so.0 \
+      --replace libgdk-3.0.dylib ${gtk3}/lib/libgdk-3.0.dylib \
+      --replace libgtk-3.0.dylib ${gtk3}/lib/libgtk-3.0.dylib
+
+    substituteInPlace generated/gtkd/pango/c/functions.d \
+      --replace libpango-1.0.so.0 ${pango.out}/lib/libpango-1.0.so.0 \
+      --replace libpangocairo-1.0.so.0 ${pango.out}/lib/libpangocairo-1.0.so.0 \
+      --replace libpango-1.0.0.dylib ${pango.out}/lib/libpango-1.0.0.dylib \
+      --replace libpangocairo-1.0.0.dylib ${pango.out}/lib/libpangocairo-1.0.0.dylib
+
+    substituteInPlace generated/gtkd/rsvg/c/functions.d \
+      --replace librsvg-2.so.2 ${librsvg}/lib/librsvg-2.so.2 \
+      --replace librsvg-2.2.dylib ${librsvg}/lib/librsvg-2.2.dylib
+
+    substituteInPlace generated/peas/peas/c/functions.d \
+      --replace libpeas-1.0.so.0 ${libpeas}/lib/libpeas-1.0.so.0 \
+      --replace libpeas-gtk-1.0.so.0 ${libpeas}/lib/libpeas-gtk-1.0.so.0 \
+      --replace libpeas-1.0.0.dylib ${libpeas}/lib/libpeas-1.0.0.dylib \
+      --replace gtk-1.0.0.dylib ${libpeas}/lib/gtk-1.0.0.dylib
+
+    substituteInPlace generated/sourceview/gsv/c/functions.d \
+      --replace libgtksourceview-4.so.0 ${gtksourceview4}/lib/libgtksourceview-4.so.0 \
+      --replace libgtksourceview-4.0.dylib ${gtksourceview4}/lib/libgtksourceview-4.0.dylib
+
+    substituteInPlace generated/vte/vte/c/functions.d \
+      --replace libvte-2.91.so.0 ${vte}/lib/libvte-2.91.so.0 \
+      --replace libvte-2.91.0.dylib ${vte}/lib/libvte-2.91.0.dylib
+  '';
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
+  ];
+
+  # The .pc files does not declare an `includedir=`, so the multiple
+  # outputs setup hook misses this.
+  postFixup = ''
+    for pc in $dev/lib/pkgconfig/*; do
+      substituteInPlace $pc \
+        --replace "$out/include" "$dev/include"
+    done
+  '';
+
+  passthru = {
+    inherit dcompiler;
+  };
+
+  meta = with lib; {
+    description = "D binding and OO wrapper for GTK";
+    homepage = "https://gtkd.org";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/gt/gtkd/paths.d b/pkgs/by-name/gt/gtkd/paths.d
new file mode 100644
index 000000000000..8793da440690
--- /dev/null
+++ b/pkgs/by-name/gt/gtkd/paths.d
@@ -0,0 +1,142 @@
+/*
+ * gtkD is free software; you can redistribute it and/or modify
+ * it under the terms of the GNU Lesser General Public License
+ * as published by the Free Software Foundation; either version 3
+ * of the License, or (at your option) any later version, with
+ * some exceptions, please read the COPYING file.
+ *
+ * gtkD is distributed in the hope that it will be useful,
+ * but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ * GNU Lesser General Public License for more details.
+ *
+ * You should have received a copy of the GNU Lesser General Public License
+ * along with gtkD; if not, write to the Free Software
+ * Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110, USA
+ *
+ * paths.d  -- list of libraries that will be dynamically linked with gtkD
+ *
+ * Added:	John Reimer	-- 2004-12-20
+ * Updated: 2005-02-21 changed names; added version(linux)
+ * Updated: 2005-05-05 updated Linux support
+ * Updated: 2008-02-16 Tango support
+ */
+
+module gtkd.paths;
+
+/*
+ * Define the Libraries that gtkD will be using.
+ *   This is a growable list, as long as the programmer
+ *   also adds to the importLibs list.
+ */
+
+enum LIBRARY
+{
+	ATK,
+	CAIRO,
+	GDK,
+	GDKPIXBUF,
+	GLIB,
+	GMODULE,
+	GOBJECT,
+	GIO,
+	GTHREAD,
+	GTK,
+	PANGO,
+	PANGOCAIRO,
+	GLGDK,
+	GLGTK,
+	GDA,
+	GSV,
+	GSV1,
+	GSTREAMER,
+	GSTINTERFACES,
+	VTE,
+	PEAS,
+	RSVG,
+}
+
+version (Windows)
+{
+	const string[LIBRARY.max+1] importLibs =
+	[
+		LIBRARY.ATK:           "libatk-1.0-0.dll",
+		LIBRARY.CAIRO:         "libcairo-2.dll",
+		LIBRARY.GDK:           "libgdk-3-0.dll",
+		LIBRARY.GDKPIXBUF:     "libgdk_pixbuf-2.0-0.dll",
+		LIBRARY.GLIB:          "libglib-2.0-0.dll",
+		LIBRARY.GMODULE:       "libgmodule-2.0-0.dll",
+		LIBRARY.GOBJECT:       "libgobject-2.0-0.dll",
+		LIBRARY.GIO:           "libgio-2.0-0.dll",
+		LIBRARY.GTHREAD:       "libgthread-2.0-0.dll",
+		LIBRARY.GTK:           "libgtk-3-0.dll",
+		LIBRARY.PANGO:         "libpango-1.0-0.dll",
+		LIBRARY.PANGOCAIRO:    "libpangocairo-1.0-0.dll",
+		LIBRARY.GLGDK:         "libgdkglext-3.0-0.dll",
+		LIBRARY.GLGTK:         "libgtkglext-3.0-0.dll",
+		LIBRARY.GDA:           "libgda-4.0-4.dll",
+		LIBRARY.GSV:           "libgtksourceview-3.0-0.dll",
+		LIBRARY.GSV1:          "libgtksourceview-3.0-1.dll",
+		LIBRARY.GSTREAMER:     "libgstreamer-1.0.dll",
+		LIBRARY.GSTINTERFACES: "libgstvideo-1.0.dll",
+		LIBRARY.VTE:           "libvte-2.91.dll",
+		LIBRARY.PEAS:          "libpeas-1.0.dll",
+		LIBRARY.RSVG:          "librsvg-2-2.dll",
+	];
+}
+else version(darwin)
+{
+	const string[LIBRARY.max+1] importLibs =
+	[
+		LIBRARY.ATK:           "@atk@/lib/libatk-1.0.dylib",
+		LIBRARY.CAIRO:         "@cairo@/lib/libcairo.dylib",
+		LIBRARY.GDK:           "@gtk3@/lib/libgdk-3.0.dylib",
+		LIBRARY.GDKPIXBUF:     "@gdk_pixbuf@/lib/libgdk_pixbuf-2.0.dylib",
+		LIBRARY.GLIB:          "@glib@/lib/libglib-2.0.dylib",
+		LIBRARY.GMODULE:       "@glib@/lib/libgmodule-2.0.dylib",
+		LIBRARY.GOBJECT:       "@glib@/lib/libgobject-2.0.dylib",
+		LIBRARY.GIO:           "@glib@/lib/libgio-2.0.dylib",
+		LIBRARY.GTHREAD:       "@glib@/lib/libgthread-2.0.dylib",
+		LIBRARY.GTK:           "@gtk3@/lib/libgtk-3.0.dylib",
+		LIBRARY.PANGO:         "@pango@/lib/libpango-1.0.dylib",
+		LIBRARY.PANGOCAIRO:    "@pango@/lib/libpangocairo-1.0.dylib",
+		LIBRARY.GLGDK:         "libgdkglext-3.0.dylib",
+		LIBRARY.GLGTK:         "libgtkglext-3.0.dylib",
+		LIBRARY.GDA:           "@libgda@/lib/libgda-2.dylib",
+		LIBRARY.GSV:           "@gtksourceview4@/lib/libgtksourceview-4.0.dylib",
+		LIBRARY.GSV1:          "@gtksourceview4@/lib/libgtksourceview-4.0.dylib",
+		LIBRARY.GSTREAMER:     "@gstreamer@/lib/libgstreamer-1.0.dylib",
+		LIBRARY.GSTINTERFACES: "@gst_plugins_base@/lib/libgstvideo-1.0.dylib",
+		LIBRARY.VTE:           "@vte@/lib/libvte-2.91.dylib",
+		LIBRARY.PEAS:          "@libpeas@/lib/libpeas-1.0.dylib",
+		LIBRARY.RSVG:          "@librsvg@/lib/librsvg-2.dylib",
+	];
+}
+else
+{
+	const string[LIBRARY.max+1] importLibs =
+	[
+		LIBRARY.ATK:           "@atk@/lib/libatk-1.0.so.0",
+		LIBRARY.CAIRO:         "@cairo@/lib/libcairo.so.2",
+		LIBRARY.GDK:           "@gtk3@/lib/libgdk-3.so.0",
+		LIBRARY.GDKPIXBUF:     "@gdk_pixbuf@/lib/libgdk_pixbuf-2.0.so.0",
+		LIBRARY.GLIB:          "@glib@/lib/libglib-2.0.so.0",
+		LIBRARY.GMODULE:       "@glib@/lib/libgmodule-2.0.so.0",
+		LIBRARY.GOBJECT:       "@glib@/lib/libgobject-2.0.so.0",
+		LIBRARY.GIO:           "@glib@/lib/libgio-2.0.so.0",
+		LIBRARY.GTHREAD:       "@glib@/lib/libgthread-2.0.so.0",
+		LIBRARY.GTK:           "@gtk3@/lib/libgtk-3.so.0",
+		LIBRARY.PANGO:         "@pango@/lib/libpango-1.0.so.0",
+		LIBRARY.PANGOCAIRO:    "@pango@/lib/libpangocairo-1.0.so.0",
+		LIBRARY.GLGDK:         "libgdkglext-3.0.so.0",
+		LIBRARY.GLGTK:         "libgtkglext-3.0.so.0",
+		LIBRARY.GDA:           "@libgda@/lib/libgda-4.0.so.4",
+		LIBRARY.GSV:           "@gtksourceview4@/lib/libgtksourceview-4.so.0",
+		LIBRARY.GSV1:          "@gtksourceview4@/lib/libgtksourceview-4.so.0",
+		LIBRARY.GSTREAMER:     "@gstreamer@/lib/libgstreamer-1.0.so.0",
+		LIBRARY.GSTINTERFACES: "@gst_plugins_base@/lib/libgstvideo-1.0.so.0",
+		LIBRARY.VTE:           "@vte@/lib/libvte-2.91.so.0",
+		LIBRARY.PEAS:          "@libpeas@/lib/libpeas-1.0.so.0",
+		LIBRARY.RSVG:          "@librsvg@/lib/librsvg-2.so.2",
+	];
+}
diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
deleted file mode 100644
index a50e227124eb..000000000000
--- a/pkgs/development/libraries/gtkd/default.nix
+++ /dev/null
@@ -1,164 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  atk,
-  cairo,
-  dcompiler,
-  gdk-pixbuf,
-  gst_all_1,
-  librsvg,
-  glib,
-  gtk3,
-  gtksourceview4,
-  libpeas,
-  pango,
-  pkg-config,
-  which,
-  vte,
-}:
-
-let
-  inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
-in
-stdenv.mkDerivation rec {
-  pname = "gtkd";
-  version = "3.10.0";
-
-  src = fetchzip {
-    url = "https://gtkd.org/Downloads/sources/GtkD-${version}.zip";
-    sha256 = "DEKVDexGyg/T3SdnnvRjaHq1LbDo8ekNslxKROpMCCE=";
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [
-    dcompiler
-    pkg-config
-    which
-  ];
-  propagatedBuildInputs = [
-    atk
-    cairo
-    gdk-pixbuf
-    glib
-    gstreamer
-    gst-plugins-base
-    gtk3
-    gtksourceview4
-    libpeas
-    librsvg
-    pango
-    vte
-  ];
-
-  postPatch = ''
-    substituteAll ${./paths.d} generated/gtkd/gtkd/paths.d
-
-    substituteInPlace generated/gstreamer/gst/app/c/functions.d \
-      --replace libgstapp-1.0.so.0 ${gst-plugins-base}/lib/libgstapp-1.0.so.0 \
-      --replace libgstapp-1.0.0.dylib ${gst-plugins-base}/lib/libgstapp-1.0.0.dylib
-
-    substituteInPlace generated/gstreamer/gst/base/c/functions.d \
-      --replace libgstbase-1.0.so.0 ${gstreamer.out}/lib/libgstbase-1.0.so.0 \
-      --replace libgstbase-1.0.0.dylib ${gstreamer.out}/lib/libgstbase-1.0.0.dylib
-
-    substituteInPlace generated/gstreamer/gst/mpegts/c/functions.d \
-      --replace libgstmpegts-1.0.so.0 ${gst-plugins-bad.out}/lib/libgstmpegts-1.0.so.0 \
-      --replace libgstmpegts-1.0.0.dylib ${gst-plugins-bad.out}/lib/libgstmpegts-1.0.0.dylib
-
-    substituteInPlace generated/gstreamer/gstinterfaces/c/functions.d \
-      --replace libgstvideo-1.0.so.0 ${gst-plugins-base}/lib/libgstvideo-1.0.so.0 \
-      --replace libgstvideo-1.0.0.dylib ${gst-plugins-base}/lib/libgstvideo-1.0.0.dylib
-
-    substituteInPlace generated/gstreamer/gstreamer/c/functions.d \
-      --replace libgstreamer-1.0.so.0 ${gstreamer}/lib/libgstreamer-1.0.so.0 \
-      --replace libgstreamer-1.0.0.dylib ${gstreamer}/lib/libgstreamer-1.0.0.dylib
-
-    substituteInPlace generated/gtkd/atk/c/functions.d \
-      --replace libatk-1.0.so.0 ${atk}/lib/libatk-1.0.so.0 \
-      --replace libatk-1.0.0.dylib ${atk}/lib/libatk-1.0.0.dylib
-
-    substituteInPlace generated/gtkd/cairo/c/functions.d \
-      --replace libcairo.so.2 ${cairo}/lib/libcairo.so.2 \
-      --replace libcairo.dylib ${cairo}/lib/libcairo.dylib
-
-    substituteInPlace generated/gtkd/gdk/c/functions.d \
-      --replace libgdk-3.so.0 ${gtk3}/lib/libgdk-3.so.0 \
-      --replace libgdk-3.0.dylib ${gtk3}/lib/libgdk-3.0.dylib
-
-    substituteInPlace generated/gtkd/gdkpixbuf/c/functions.d \
-      --replace libgdk_pixbuf-2.0.so.0 ${gdk-pixbuf}/lib/libgdk_pixbuf-2.0.so.0 \
-      --replace libgdk_pixbuf-2.0.0.dylib ${gdk-pixbuf}/lib/libgdk_pixbuf-2.0.0.dylib
-
-    substituteInPlace generated/gtkd/gio/c/functions.d \
-      --replace libgio-2.0.so.0 ${glib.out}/lib/libgio-2.0.so.0 \
-      --replace libgio-2.0.0.dylib ${glib.out}/lib/libgio-2.0.0.dylib
-
-    substituteInPlace generated/gtkd/glib/c/functions.d \
-      --replace libglib-2.0.so.0 ${glib.out}/lib/libglib-2.0.so.0 \
-      --replace libgmodule-2.0.so.0 ${glib.out}/lib/libgmodule-2.0.so.0 \
-      --replace libgobject-2.0.so.0 ${glib.out}/lib/libgobject-2.0.so.0 \
-      --replace libglib-2.0.0.dylib ${glib.out}/lib/libglib-2.0.0.dylib \
-      --replace libgmodule-2.0.0.dylib ${glib.out}/lib/libgmodule-2.0.0.dylib \
-      --replace libgobject-2.0.0.dylib ${glib.out}/lib/libgobject-2.0.0.dylib
-
-    substituteInPlace generated/gtkd/gobject/c/functions.d \
-      --replace libgobject-2.0.so.0 ${glib.out}/lib/libgobject-2.0.so.0 \
-      --replace libgobject-2.0.0.dylib ${glib.out}/lib/libgobject-2.0.0.dylib
-
-    substituteInPlace generated/gtkd/gtk/c/functions.d \
-      --replace libgdk-3.so.0 ${gtk3}/lib/libgdk-3.so.0 \
-      --replace libgtk-3.so.0 ${gtk3}/lib/libgtk-3.so.0 \
-      --replace libgdk-3.0.dylib ${gtk3}/lib/libgdk-3.0.dylib \
-      --replace libgtk-3.0.dylib ${gtk3}/lib/libgtk-3.0.dylib
-
-    substituteInPlace generated/gtkd/pango/c/functions.d \
-      --replace libpango-1.0.so.0 ${pango.out}/lib/libpango-1.0.so.0 \
-      --replace libpangocairo-1.0.so.0 ${pango.out}/lib/libpangocairo-1.0.so.0 \
-      --replace libpango-1.0.0.dylib ${pango.out}/lib/libpango-1.0.0.dylib \
-      --replace libpangocairo-1.0.0.dylib ${pango.out}/lib/libpangocairo-1.0.0.dylib
-
-    substituteInPlace generated/gtkd/rsvg/c/functions.d \
-      --replace librsvg-2.so.2 ${librsvg}/lib/librsvg-2.so.2 \
-      --replace librsvg-2.2.dylib ${librsvg}/lib/librsvg-2.2.dylib
-
-    substituteInPlace generated/peas/peas/c/functions.d \
-      --replace libpeas-1.0.so.0 ${libpeas}/lib/libpeas-1.0.so.0 \
-      --replace libpeas-gtk-1.0.so.0 ${libpeas}/lib/libpeas-gtk-1.0.so.0 \
-      --replace libpeas-1.0.0.dylib ${libpeas}/lib/libpeas-1.0.0.dylib \
-      --replace gtk-1.0.0.dylib ${libpeas}/lib/gtk-1.0.0.dylib
-
-    substituteInPlace generated/sourceview/gsv/c/functions.d \
-      --replace libgtksourceview-4.so.0 ${gtksourceview4}/lib/libgtksourceview-4.so.0 \
-      --replace libgtksourceview-4.0.dylib ${gtksourceview4}/lib/libgtksourceview-4.0.dylib
-
-    substituteInPlace generated/vte/vte/c/functions.d \
-      --replace libvte-2.91.so.0 ${vte}/lib/libvte-2.91.so.0 \
-      --replace libvte-2.91.0.dylib ${vte}/lib/libvte-2.91.0.dylib
-  '';
-
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-    "PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
-  ];
-
-  # The .pc files does not declare an `includedir=`, so the multiple
-  # outputs setup hook misses this.
-  postFixup = ''
-    for pc in $dev/lib/pkgconfig/*; do
-      substituteInPlace $pc \
-        --replace "$out/include" "$dev/include"
-    done
-  '';
-
-  passthru = {
-    inherit dcompiler;
-  };
-
-  meta = with lib; {
-    description = "D binding and OO wrapper for GTK";
-    homepage = "https://gtkd.org";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/development/libraries/gtkd/paths.d b/pkgs/development/libraries/gtkd/paths.d
deleted file mode 100644
index 8793da440690..000000000000
--- a/pkgs/development/libraries/gtkd/paths.d
+++ /dev/null
@@ -1,142 +0,0 @@
-/*
- * gtkD is free software; you can redistribute it and/or modify
- * it under the terms of the GNU Lesser General Public License
- * as published by the Free Software Foundation; either version 3
- * of the License, or (at your option) any later version, with
- * some exceptions, please read the COPYING file.
- *
- * gtkD is distributed in the hope that it will be useful,
- * but WITHOUT ANY WARRANTY; without even the implied warranty of
- * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- * GNU Lesser General Public License for more details.
- *
- * You should have received a copy of the GNU Lesser General Public License
- * along with gtkD; if not, write to the Free Software
- * Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110, USA
- *
- * paths.d  -- list of libraries that will be dynamically linked with gtkD
- *
- * Added:	John Reimer	-- 2004-12-20
- * Updated: 2005-02-21 changed names; added version(linux)
- * Updated: 2005-05-05 updated Linux support
- * Updated: 2008-02-16 Tango support
- */
-
-module gtkd.paths;
-
-/*
- * Define the Libraries that gtkD will be using.
- *   This is a growable list, as long as the programmer
- *   also adds to the importLibs list.
- */
-
-enum LIBRARY
-{
-	ATK,
-	CAIRO,
-	GDK,
-	GDKPIXBUF,
-	GLIB,
-	GMODULE,
-	GOBJECT,
-	GIO,
-	GTHREAD,
-	GTK,
-	PANGO,
-	PANGOCAIRO,
-	GLGDK,
-	GLGTK,
-	GDA,
-	GSV,
-	GSV1,
-	GSTREAMER,
-	GSTINTERFACES,
-	VTE,
-	PEAS,
-	RSVG,
-}
-
-version (Windows)
-{
-	const string[LIBRARY.max+1] importLibs =
-	[
-		LIBRARY.ATK:           "libatk-1.0-0.dll",
-		LIBRARY.CAIRO:         "libcairo-2.dll",
-		LIBRARY.GDK:           "libgdk-3-0.dll",
-		LIBRARY.GDKPIXBUF:     "libgdk_pixbuf-2.0-0.dll",
-		LIBRARY.GLIB:          "libglib-2.0-0.dll",
-		LIBRARY.GMODULE:       "libgmodule-2.0-0.dll",
-		LIBRARY.GOBJECT:       "libgobject-2.0-0.dll",
-		LIBRARY.GIO:           "libgio-2.0-0.dll",
-		LIBRARY.GTHREAD:       "libgthread-2.0-0.dll",
-		LIBRARY.GTK:           "libgtk-3-0.dll",
-		LIBRARY.PANGO:         "libpango-1.0-0.dll",
-		LIBRARY.PANGOCAIRO:    "libpangocairo-1.0-0.dll",
-		LIBRARY.GLGDK:         "libgdkglext-3.0-0.dll",
-		LIBRARY.GLGTK:         "libgtkglext-3.0-0.dll",
-		LIBRARY.GDA:           "libgda-4.0-4.dll",
-		LIBRARY.GSV:           "libgtksourceview-3.0-0.dll",
-		LIBRARY.GSV1:          "libgtksourceview-3.0-1.dll",
-		LIBRARY.GSTREAMER:     "libgstreamer-1.0.dll",
-		LIBRARY.GSTINTERFACES: "libgstvideo-1.0.dll",
-		LIBRARY.VTE:           "libvte-2.91.dll",
-		LIBRARY.PEAS:          "libpeas-1.0.dll",
-		LIBRARY.RSVG:          "librsvg-2-2.dll",
-	];
-}
-else version(darwin)
-{
-	const string[LIBRARY.max+1] importLibs =
-	[
-		LIBRARY.ATK:           "@atk@/lib/libatk-1.0.dylib",
-		LIBRARY.CAIRO:         "@cairo@/lib/libcairo.dylib",
-		LIBRARY.GDK:           "@gtk3@/lib/libgdk-3.0.dylib",
-		LIBRARY.GDKPIXBUF:     "@gdk_pixbuf@/lib/libgdk_pixbuf-2.0.dylib",
-		LIBRARY.GLIB:          "@glib@/lib/libglib-2.0.dylib",
-		LIBRARY.GMODULE:       "@glib@/lib/libgmodule-2.0.dylib",
-		LIBRARY.GOBJECT:       "@glib@/lib/libgobject-2.0.dylib",
-		LIBRARY.GIO:           "@glib@/lib/libgio-2.0.dylib",
-		LIBRARY.GTHREAD:       "@glib@/lib/libgthread-2.0.dylib",
-		LIBRARY.GTK:           "@gtk3@/lib/libgtk-3.0.dylib",
-		LIBRARY.PANGO:         "@pango@/lib/libpango-1.0.dylib",
-		LIBRARY.PANGOCAIRO:    "@pango@/lib/libpangocairo-1.0.dylib",
-		LIBRARY.GLGDK:         "libgdkglext-3.0.dylib",
-		LIBRARY.GLGTK:         "libgtkglext-3.0.dylib",
-		LIBRARY.GDA:           "@libgda@/lib/libgda-2.dylib",
-		LIBRARY.GSV:           "@gtksourceview4@/lib/libgtksourceview-4.0.dylib",
-		LIBRARY.GSV1:          "@gtksourceview4@/lib/libgtksourceview-4.0.dylib",
-		LIBRARY.GSTREAMER:     "@gstreamer@/lib/libgstreamer-1.0.dylib",
-		LIBRARY.GSTINTERFACES: "@gst_plugins_base@/lib/libgstvideo-1.0.dylib",
-		LIBRARY.VTE:           "@vte@/lib/libvte-2.91.dylib",
-		LIBRARY.PEAS:          "@libpeas@/lib/libpeas-1.0.dylib",
-		LIBRARY.RSVG:          "@librsvg@/lib/librsvg-2.dylib",
-	];
-}
-else
-{
-	const string[LIBRARY.max+1] importLibs =
-	[
-		LIBRARY.ATK:           "@atk@/lib/libatk-1.0.so.0",
-		LIBRARY.CAIRO:         "@cairo@/lib/libcairo.so.2",
-		LIBRARY.GDK:           "@gtk3@/lib/libgdk-3.so.0",
-		LIBRARY.GDKPIXBUF:     "@gdk_pixbuf@/lib/libgdk_pixbuf-2.0.so.0",
-		LIBRARY.GLIB:          "@glib@/lib/libglib-2.0.so.0",
-		LIBRARY.GMODULE:       "@glib@/lib/libgmodule-2.0.so.0",
-		LIBRARY.GOBJECT:       "@glib@/lib/libgobject-2.0.so.0",
-		LIBRARY.GIO:           "@glib@/lib/libgio-2.0.so.0",
-		LIBRARY.GTHREAD:       "@glib@/lib/libgthread-2.0.so.0",
-		LIBRARY.GTK:           "@gtk3@/lib/libgtk-3.so.0",
-		LIBRARY.PANGO:         "@pango@/lib/libpango-1.0.so.0",
-		LIBRARY.PANGOCAIRO:    "@pango@/lib/libpangocairo-1.0.so.0",
-		LIBRARY.GLGDK:         "libgdkglext-3.0.so.0",
-		LIBRARY.GLGTK:         "libgtkglext-3.0.so.0",
-		LIBRARY.GDA:           "@libgda@/lib/libgda-4.0.so.4",
-		LIBRARY.GSV:           "@gtksourceview4@/lib/libgtksourceview-4.so.0",
-		LIBRARY.GSV1:          "@gtksourceview4@/lib/libgtksourceview-4.so.0",
-		LIBRARY.GSTREAMER:     "@gstreamer@/lib/libgstreamer-1.0.so.0",
-		LIBRARY.GSTINTERFACES: "@gst_plugins_base@/lib/libgstvideo-1.0.so.0",
-		LIBRARY.VTE:           "@vte@/lib/libvte-2.91.so.0",
-		LIBRARY.PEAS:          "@libpeas@/lib/libpeas-1.0.so.0",
-		LIBRARY.RSVG:          "@librsvg@/lib/librsvg-2.so.2",
-	];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 165a1309d0d7..55fbe1a12a3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3208,8 +3208,6 @@ with pkgs;
 
   gssdp-tools = callPackage ../development/libraries/gssdp/tools.nix { };
 
-  gtkd = callPackage ../development/libraries/gtkd { dcompiler = ldc; };
-
   gup = callPackage ../development/tools/build-managers/gup { };
 
   gupnp = callPackage ../development/libraries/gupnp { };
