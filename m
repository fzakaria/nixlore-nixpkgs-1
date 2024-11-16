From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt5.qtbase: use system freetype and libpng
Date: Sat, 16 Nov 2024 04:41:25 +0000
Message-ID: <356358.patch.6b0ac89b2214@nixpkgs.nixlore.dev>
In-Reply-To: <356358@nixpkgs.nixlore.dev>
References: <356358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356358/commits/6b0ac89b2214b39712957fcf14f50103afe94c4a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These work on Darwin, and using the system libpng avoids an issue trying to build the vendored version of libpng with clang 18.
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index fe502ad692d6..c16507886a64 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: ({
     libxml2 libxslt openssl sqlite zlib
 
     # Text rendering
-    harfbuzz icu
+    freetype harfbuzz icu
 
     # Image formats
     libjpeg libpng
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: ({
       dbus glib udev
 
       # Text rendering
-      fontconfig freetype
+      fontconfig
 
       libdrm
 
@@ -323,6 +323,7 @@ stdenv.mkDerivation (finalAttrs: ({
     "-system-sqlite"
     ''-${if mysqlSupport then "plugin" else "no"}-sql-mysql''
     ''-${if postgresql != null then "plugin" else "no"}-sql-psql''
+    "-system-libpng"
 
     "-make libs"
     "-make tools"
@@ -332,8 +333,6 @@ stdenv.mkDerivation (finalAttrs: ({
     ++ (
       if stdenv.hostPlatform.isDarwin then [
       "-no-fontconfig"
-      "-qt-freetype"
-      "-qt-libpng"
       "-no-framework"
       "-no-rpath"
     ] else [
@@ -351,8 +350,6 @@ stdenv.mkDerivation (finalAttrs: ({
       ''-${lib.optionalString (cups == null) "no-"}cups''
       "-dbus-linked"
       "-glib"
-    ] ++ [
-      "-system-libpng"
     ] ++ lib.optional withGtk3 "-gtk"
       ++ lib.optional withLibinput "-libinput"
       ++ [
