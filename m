From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_024/100]_gspell:_1.12.2_=E2=86=92_1.13.1?=
Date: Sun, 11 Aug 2024 13:55:06 +0000
Message-ID: <333911.patch.15a028796d96@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/15a028796d96d5076ad1b6f70c9e9762edfd192e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gspell/-/compare/1.12.2...1.13.1

Ported to meson.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
---
 .../gspell/0001-Darwin-build-fix.patch        | 60 ++++++++++------
 pkgs/development/libraries/gspell/default.nix | 68 +++++++++----------
 2 files changed, 74 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/libraries/gspell/0001-Darwin-build-fix.patch b/pkgs/development/libraries/gspell/0001-Darwin-build-fix.patch
index 6200dca189f8..361012c310f3 100644
--- a/pkgs/development/libraries/gspell/0001-Darwin-build-fix.patch
+++ b/pkgs/development/libraries/gspell/0001-Darwin-build-fix.patch
@@ -1,29 +1,49 @@
-From 2d6dd1c286eb57fbf968510318cafc94888b98de Mon Sep 17 00:00:00 2001
-From: OPNA2608 <christoph.neidahl@gmail.com>
-Date: Sun, 13 Jun 2021 21:56:03 +0200
-Subject: [PATCH] Darwin build fix
+From 339866ba796d6646f28a826b8c5f335b7b07182a Mon Sep 17 00:00:00 2001
+From: Bobby Rong <rjl931189261@126.com>
+Date: Thu, 5 Sep 2024 23:13:37 +0800
+Subject: [PATCH] build: Fix darwin build
 
+Fixes "unknown type name 'NSString'" and "undefined symbols for architecture
+arm64 __gspell_osx_get_preferred_spell_language" on darwin by restoring
+https://gitlab.gnome.org/GNOME/gspell/-/blob/1.12.2/gspell/Makefile.am#L148-L161.
 ---
- gspell/Makefile.am | 7 +++++++
- 1 file changed, 7 insertions(+)
+ gspell/meson.build | 16 +++++++++++++---
+ 1 file changed, 13 insertions(+), 3 deletions(-)
 
-diff --git a/gspell/Makefile.am b/gspell/Makefile.am
-index 69ee421..7c58973 100644
---- a/gspell/Makefile.am
-+++ b/gspell/Makefile.am
-@@ -161,6 +162,12 @@ gspell_private_headers += \
- gspell_private_c_files += \
- 	gspell-osx.c
+diff --git a/gspell/meson.build b/gspell/meson.build
+index c5156a0..60a1271 100644
+--- a/gspell/meson.build
++++ b/gspell/meson.build
+@@ -57,6 +57,17 @@ gspell_private_c_files = [
+   'gspell-utils.c',
+ ]
  
-+libgspell_core_la_CFLAGS += \
-+	-xobjective-c
++gspell_static_lib_c_args = ['-DGSPELL_COMPILATION']
++gspell_static_lib_link_args = []
 +
-+libgspell_core_la_LDFLAGS += \
-+	-framework Cocoa
++if host_machine.system() == 'darwin'
++  GSPELL_PRIVATE_HEADERS += ['gspell-osx.h']
++  gspell_private_c_files += ['gspell-osx.c']
 +
- endif # OS_OSX
++  gspell_static_lib_c_args += ['-xobjective-c']
++  gspell_static_lib_link_args += ['-framework', 'Cocoa']
++endif
++
+ headers_install_dir = get_option('includedir') / '@0@-@1@/gspell/'.format(meson.project_name(), GSPELL_API_VERSION)
+ install_headers(
+   gspell_public_headers,
+@@ -81,9 +92,8 @@ gspell_static_lib = static_library(
+   pic: true, # gspell_static_lib is linked in a shared library.
+   include_directories: ROOT_INCLUDE_DIR,
+   dependencies: GSPELL_DEPS,
+-  c_args: [
+-    '-DGSPELL_COMPILATION',
+-  ],
++  c_args: gspell_static_lib_c_args,
++  link_args: gspell_static_lib_link_args,
+ )
  
- if HAVE_INTROSPECTION
+ # For unit tests, to be able to test private functions.
 -- 
-2.29.3
+GitLab
 
diff --git a/pkgs/development/libraries/gspell/default.nix b/pkgs/development/libraries/gspell/default.nix
index 3e3ca2d59135..a459d02f9667 100644
--- a/pkgs/development/libraries/gspell/default.nix
+++ b/pkgs/development/libraries/gspell/default.nix
@@ -1,52 +1,60 @@
-{ stdenv
-, lib
-, buildPackages
-, fetchurl
-, pkg-config
-, libxml2
-, autoreconfHook
-, gtk-doc
-, glib
-, gtk3
-, enchant2
-, icu
-, vala
-, gobject-introspection
-, gnome
+{
+  stdenv,
+  lib,
+  fetchurl,
+  docbook-xsl-nons,
+  glib,
+  gobject-introspection,
+  gtk-doc,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  mesonEmulatorHook,
+  gtk3,
+  icu,
+  enchant2,
+  gnome,
 }:
 
 stdenv.mkDerivation rec {
   pname = "gspell";
-  version = "1.12.2";
+  version = "1.13.1";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
 
-  outputs = [ "out" "dev" ];
   outputBin = "dev";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "tOmTvYJ+TOtqdwsbXolQ/OO+nIsrDL6yL9+ZKAjdITk=";
+    sha256 = "zO1F6Ykro1wxuaEdYqnhVC5d/Wj3+zfDNbp0SfIM1hU=";
   };
 
   patches = [
-    # Extracted from: https://github.com/Homebrew/homebrew-core/blob/2a27fb86b08afc7ae6dff79cf64aafb8ecc93275/Formula/gspell.rb#L125-L149
-    # Dropped the GTK_MAC_* changes since gtk-mac-integration is not needed since 1.12.1
+    # https://gitlab.gnome.org/GNOME/gspell/-/merge_requests/10
     ./0001-Darwin-build-fix.patch
   ];
 
   nativeBuildInputs = [
-    pkg-config
-    vala
+    docbook-xsl-nons
+    glib # glib-mkenums
     gobject-introspection
-    libxml2
-    autoreconfHook
     gtk-doc
-    glib
+    meson
+    ninja
+    pkg-config
+    vala
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
   ];
 
   buildInputs = [
     gtk3
     icu
-    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
   ];
 
   propagatedBuildInputs = [
@@ -54,14 +62,6 @@ stdenv.mkDerivation rec {
     enchant2
   ];
 
-  configureFlags = [
-    "GLIB_COMPILE_RESOURCES=${lib.getDev buildPackages.glib}/bin/glib-compile-resources"
-    "GLIB_MKENUMS=${lib.getDev buildPackages.glib}/bin/glib-mkenums"
-    "PKG_CONFIG_VAPIGEN_VAPIGEN=${lib.getBin buildPackages.vala}/bin/vapigen"
-    "--enable-introspection=yes"
-    "--enable-vala=yes"
-  ];
-
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
