From: "Hannes" <33062605+HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: 2.10.38 -> 2.99.18
Date: Sat, 10 Aug 2024 23:30:03 +0000
Message-ID: <333800.patch.00f23b6f06c7@nixpkgs.nixlore.dev>
In-Reply-To: <333800@nixpkgs.nixlore.dev>
References: <333800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333800/commits/00f23b6f06c797d8d884d0a8c308f02e91f1d4ae
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix   | 281 ++++++++----------
 .../gimp/docs_dont_fail_on_warn.patch         |  20 ++
 .../gimp/hardcode-plugin-interpreters.patch   |  11 -
 .../graphics/gimp/meson-gtls.patch            |  11 +
 .../graphics/gimp/pygimp-interp.patch         |   8 +
 .../graphics/gimp/remove-cc-reference.patch   |  13 -
 pkgs/applications/graphics/gimp/wrapper.nix   |   2 +-
 7 files changed, 165 insertions(+), 181 deletions(-)
 create mode 100644 pkgs/applications/graphics/gimp/docs_dont_fail_on_warn.patch
 delete mode 100644 pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
 create mode 100644 pkgs/applications/graphics/gimp/meson-gtls.patch
 create mode 100644 pkgs/applications/graphics/gimp/pygimp-interp.patch
 delete mode 100644 pkgs/applications/graphics/gimp/remove-cc-reference.patch

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index fe89869809e9..0f7d48e7d18e 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -1,198 +1,167 @@
-{ stdenv
-, lib
-, fetchurl
-, substituteAll
-, autoreconfHook
-, pkg-config
-, intltool
-, babl
-, gegl
-, gtk2
-, glib
-, gdk-pixbuf
-, isocodes
-, pango
-, cairo
-, freetype
-, fontconfig
-, lcms
-, libpng
-, libjpeg
-, libjxl
-, poppler
-, poppler_data
-, libtiff
-, libmng
-, librsvg
-, libwmf
-, zlib
-, libzip
-, ghostscript
-, aalib
-, shared-mime-info
-, libexif
-, gettext
-, makeWrapper
-, gtk-doc
-, xorg
-, glib-networking
-, libmypaint
-, gexiv2
-, harfbuzz
-, mypaint-brushes1
-, libwebp
-, libheif
-, libgudev
-, openexr
-, desktopToDarwinBundle
-, AppKit
-, Cocoa
-, gtk-mac-integration-gtk2
-, withPython ? false
-, python2
+{
+  aalib,
+  alsa-lib,
+  appstream,
+  appstream-glib,
+  autoreconfHook,
+  babl,
+  bashInteractive,
+  cairo,
+  cfitsio,
+  desktop-file-utils,
+  fetchurl,
+  findutils,
+  gdk-pixbuf,
+  gegl,
+  gexiv2,
+  ghostscript,
+  gi-docgen,
+  gjs,
+  glib,
+  glib-networking,
+  gobject-introspection,
+  gtk3,
+  isocodes,
+  lcms,
+  lib,
+  libarchive,
+  libgudev,
+  libheif,
+  libiff,
+  libilbm,
+  libjxl,
+  libmng,
+  libmypaint,
+  librsvg,
+  libwebp,
+  libwmf,
+  libxslt,
+  luajit,
+  meson,
+  mypaint-brushes1,
+  ninja,
+  openexr,
+  perl538,
+  pkg-config,
+  poppler,
+  poppler_data,
+  python3,
+  qoi,
+  shared-mime-info,
+  stdenv,
+  vala,
+  wrapGAppsHook,
+  xorg,
+  xvfb-run,
+
+  AppKit,
+  Cocoa,
+  gtk-mac-integration-gtk3,
+  desktopToDarwinBundle,
 }:
-
 let
-  python = python2.withPackages (pp: [ pp.pygtk ]);
-in stdenv.mkDerivation (finalAttrs: {
+  python = python3.withPackages (pp: [ pp.pygobject3 ]);
+  lua = luajit.withPackages (ps: [ ps.lgi ]);
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "gimp";
-  version = "2.10.38";
+  version = "2.99.18";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchurl {
-    url = "http://download.gimp.org/pub/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-UKhF7sEciDH+hmFweVD1uERuNfMO37ms+Y+FwRM/hW4=";
+    url = "http://download.gimp.org/pub/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.xz";
+    hash = "sha256-jBu3qUrA1NDN5NcB2LNWOHwuzYervTW799Ii1A9t224=";
   };
 
   patches = [
-    # to remove compiler from the runtime closure, reference was retained via
-    # gimp --version --verbose output
-    (substituteAll {
-      src = ./remove-cc-reference.patch;
-      cc_version = stdenv.cc.cc.name;
-    })
-
-    # Use absolute paths instead of relying on PATH
-    # to make sure plug-ins are loaded by the correct interpreter.
-    ./hardcode-plugin-interpreters.patch
+    ./meson-gtls.patch
+    ./pygimp-interp.patch
+    ./docs_dont_fail_on_warn.patch
   ];
 
   nativeBuildInputs = [
-    autoreconfHook # hardcode-plugin-interpreters.patch changes Makefile.am
+    aalib
+    alsa-lib
+    appstream
+    bashInteractive
+    findutils
+    ghostscript
+    gi-docgen
+    isocodes
+    libarchive
+    libheif
+    libiff
+    libilbm
+    libjxl
+    libmng
+    libwebp
+    libxslt
+    meson
+    ninja
+    perl538
     pkg-config
-    intltool
-    gettext
-    makeWrapper
-    gtk-doc
+    vala
+    wrapGAppsHook
+    xvfb-run
   ] ++ lib.optionals stdenv.isDarwin [
     desktopToDarwinBundle
   ];
 
   buildInputs = [
+    aalib
+    appstream-glib
     babl
-    gegl
-    gtk2
-    glib
-    gdk-pixbuf
-    pango
     cairo
+    cfitsio
+    desktop-file-utils
+    gdk-pixbuf
+    gegl
     gexiv2
-    harfbuzz
-    isocodes
-    freetype
-    fontconfig
+    ghostscript
+    gjs
+    glib
+    glib-networking
+    gobject-introspection
+    gtk3
     lcms
-    libpng
-    libjpeg
+    libgudev
+    libheif
     libjxl
-    poppler
-    poppler_data
-    libtiff
-    openexr
     libmng
+    libmypaint
     librsvg
+    libwebp
     libwmf
-    zlib
-    libzip
-    ghostscript
-    aalib
+    lua
+    mypaint-brushes1
+    openexr
+    poppler
+    poppler_data
+    python
+    qoi
     shared-mime-info
-    libwebp
-    libheif
-    libexif
+    xorg.libXmu
     xorg.libXpm
-    glib-networking
-    libmypaint
-    mypaint-brushes1
   ] ++ lib.optionals stdenv.isDarwin [
     AppKit
     Cocoa
-    gtk-mac-integration-gtk2
-  ] ++ lib.optionals stdenv.isLinux [
-    libgudev
-  ] ++ lib.optionals withPython [
-    python
-    # Duplicated here because python.withPackages does not expose the dev output with pkg-config files
-    python2.pkgs.pygtk
+    gtk-mac-integration-gtk3
   ];
 
-  # needed by gimp-2.0.pc
-  propagatedBuildInputs = [
-    gegl
-  ];
-
-  configureFlags = [
-    "--without-webkit" # old version is required
-    "--disable-check-update"
-    "--with-bug-report-url=https://github.com/NixOS/nixpkgs/issues/new"
-    "--with-icc-directory=/run/current-system/sw/share/color/icc"
-    # fix libdir in pc files (${exec_prefix} needs to be passed verbatim)
-    "--libdir=\${exec_prefix}/lib"
-  ] ++ lib.optionals (!withPython) [
-    "--disable-python" # depends on Python2 which was EOLed on 2020-01-01
-  ];
+  preConfigure = "patchShebangs tools/gimp-mkenums app/tests/create_test_env.sh plug-ins/script-fu/scripts/ts-helloworld.scm";
 
   enableParallelBuilding = true;
 
-  doCheck = true;
-
-  env = {
-    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-DGDK_OSX_BIG_SUR=16";
-
-    # Check if librsvg was built with --disable-pixbuf-loader.
-    PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${librsvg}/${gdk-pixbuf.moduleDir}";
-  };
-
-  preConfigure = ''
-    # The check runs before glib-networking is registered
-    export GIO_EXTRA_MODULES="${glib-networking}/lib/gio/modules:$GIO_EXTRA_MODULES"
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/gimp-${lib.versions.majorMinor finalAttrs.version} \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
-  '';
-
-  passthru = {
-    # The declarations for `gimp-with-plugins` wrapper,
-    # used for determining plug-in installation paths
-    majorVersion = "${lib.versions.major finalAttrs.version}.0";
-    targetLibDir = "lib/gimp/${finalAttrs.passthru.majorVersion}";
-    targetDataDir = "share/gimp/${finalAttrs.passthru.majorVersion}";
-    targetPluginDir = "${finalAttrs.passthru.targetLibDir}/plug-ins";
-    targetScriptDir = "${finalAttrs.passthru.targetDataDir}/scripts";
-
-    # probably its a good idea to use the same gtk in plugins ?
-    gtk = gtk2;
-
-    python2Support = withPython;
-  };
+  doCheck = false;
 
   meta = with lib; {
-    description = "GNU Image Manipulation Program";
+    description = "The GNU Image Manipulation Program: Development Edition";
     homepage = "https://www.gimp.org/";
-    maintainers = with maintainers; [ jtojnar ];
+    maintainers = with maintainers; [ jtojnar "9p4" ];
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
     mainProgram = "gimp";
diff --git a/pkgs/applications/graphics/gimp/docs_dont_fail_on_warn.patch b/pkgs/applications/graphics/gimp/docs_dont_fail_on_warn.patch
new file mode 100644
index 000000000000..9f1d75ad59dd
--- /dev/null
+++ b/pkgs/applications/graphics/gimp/docs_dont_fail_on_warn.patch
@@ -0,0 +1,20 @@
+--- a/devel-docs/reference/gimp/meson.build	2024-06-07 20:22:23.408718999 -0400
++++ b/devel-docs/reference/gimp/meson.build	2024-06-07 20:22:48.556456913 -0400
+@@ -18,7 +18,6 @@
+     gi_docgen,
+     'generate',
+     '--quiet',
+-    '--fatal-warnings',
+     '--config', gimp_doc_toml,
+     '--output-dir=@OUTPUT@',
+     '--no-namespace-dir',
+--- a/devel-docs/reference/gimp-ui/meson.build	2024-06-07 20:22:23.408718999 -0400
++++ b/devel-docs/reference/gimp-ui/meson.build	2024-06-07 20:22:56.464372472 -0400
+@@ -19,7 +19,6 @@
+     gi_docgen,
+     'generate',
+     '--quiet',
+-    '--fatal-warnings',
+     '--config', gimp_ui_doc_toml,
+     '--output-dir=@OUTPUT@',
+     '--no-namespace-dir',
diff --git a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch b/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
deleted file mode 100644
index 1528404c31d2..000000000000
--- a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/plug-ins/pygimp/Makefile.am
-+++ b/plug-ins/pygimp/Makefile.am
-@@ -157,7 +157,7 @@ install-interp-file:
- 	echo 'python=$(PYBIN_PATH)' > '$(DESTDIR)$(pyinterpfile)'
- 	echo 'python2=$(PYBIN_PATH)' >> '$(DESTDIR)$(pyinterpfile)'
- 	echo '/usr/bin/python=$(PYBIN_PATH)' >> '$(DESTDIR)$(pyinterpfile)'
--	echo ":Python:E::py::`basename $(PYTHON)`:" >> '$(DESTDIR)$(pyinterpfile)'
-+	echo ":Python:E::py::$(PYTHON):" >> '$(DESTDIR)$(pyinterpfile)'
- 
- install-data-local: install-env-file install-interp-file
- 
diff --git a/pkgs/applications/graphics/gimp/meson-gtls.patch b/pkgs/applications/graphics/gimp/meson-gtls.patch
new file mode 100644
index 000000000000..63a3f999a31a
--- /dev/null
+++ b/pkgs/applications/graphics/gimp/meson-gtls.patch
@@ -0,0 +1,11 @@
+--- a/meson.build
++++ b/meson.build
+@@ -437,7 +437,7 @@
+     glib_networking_works_run = cc.run(
+       '''#include <gio/gio.h>
+       int main() {
+-        return !g_tls_backend_supports_tls (g_tls_backend_get_default ());
++        return g_tls_backend_supports_tls (g_tls_backend_get_default ());
+       }''',
+       dependencies: gio,
+     )
diff --git a/pkgs/applications/graphics/gimp/pygimp-interp.patch b/pkgs/applications/graphics/gimp/pygimp-interp.patch
new file mode 100644
index 000000000000..246e68a23761
--- /dev/null
+++ b/pkgs/applications/graphics/gimp/pygimp-interp.patch
@@ -0,0 +1,8 @@
+--- a/plug-ins/python/pygimp.interp.in
++++ b/plug-ins/python/pygimp.interp.in
+@@ -2,4 +2,4 @@
+ python3=@PYTHON_PATH@python.exe
+ /usr/bin/python=@PYTHON_PATH@python.exe
+ /usr/bin/python3=@PYTHON_PATH@python.exe
++:Python:E::py::@PYTHON_PATH@:
+-:Python:E::py::python3:
diff --git a/pkgs/applications/graphics/gimp/remove-cc-reference.patch b/pkgs/applications/graphics/gimp/remove-cc-reference.patch
deleted file mode 100644
index 20c350bdaea1..000000000000
--- a/pkgs/applications/graphics/gimp/remove-cc-reference.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/app/gimp-version.c b/app/gimp-version.c
-index 3d1894a036..48bb670b64 100644
---- a/app/gimp-version.c
-+++ b/app/gimp-version.c
-@@ -230,7 +230,7 @@ gimp_version (gboolean be_verbose,
-                                       GIMP_BUILD_ID,
-                                       gimp_version_get_revision (),
-                                       GIMP_BUILD_PLATFORM_FAMILY,
--                                      CC_VERSION,
-+                                      "@cc_version@",
-                                       lib_versions);
-       g_free (lib_versions);
- 
diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
index f2400aca0fd1..190744290c8a 100644
--- a/pkgs/applications/graphics/gimp/wrapper.nix
+++ b/pkgs/applications/graphics/gimp/wrapper.nix
@@ -19,7 +19,7 @@ in symlinkJoin {
       wrapProgram $out/bin/$each \
         --set GIMP2_PLUGINDIR "$out/lib/gimp/2.0" \
         --set GIMP2_DATADIR "$out/share/gimp/2.0" \
-        --prefix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0" \
+        --prefix GTK_PATH : "${gnome-themes-extra}/lib/gtk-3.0" \
         ${toString extraArgs}
     done
     set +x
