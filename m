From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] Avoid top-level `with ...;` in pkgs/development/python-modules/pillow/generic.nix
Date: Mon, 25 Mar 2024 21:35:16 +0000
Message-ID: <299022.patch.80555c4006a6@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/80555c4006a66f39ed22bc4492e86ff71a476af7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pillow/generic.nix         | 39 +++++++++++++++----
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 33276d3abd08..936ee1df7715 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -5,10 +5,35 @@
 , patches ? []
 , meta
 , passthru ? {}
+, buildPythonPackage
+, format
+, lib
+, stdenv
+, olefile
+, defusedxml
+, pytestCheckHook
+, numpy
+, setuptools
+, freetype
+, libjpeg
+, openjpeg
+, libimagequant
+, zlib
+, libtiff
+, libwebp
+, libxcrypt
+, tcl
+, lcms2
+, libxcb
+, isPyPy
+, tk
+, libX11
 , ...
-}@args:
+}:
 
-with args;
+let
+  inherit (lib) optionals optionalString versionAtLeast;
+in
 
 buildPythonPackage rec {
   inherit pname version format src meta passthru patches;
@@ -27,7 +52,7 @@ buildPythonPackage rec {
     "test_roundtrip"
     "test_basic"
     "test_custom_metadata"
-  ] ++ lib.optionals stdenv.isDarwin [
+  ] ++ optionals stdenv.isDarwin [
     # Disable darwin tests which require executables: `iconutil` and `screencapture`
     "test_grab"
     "test_grabclipboard"
@@ -35,15 +60,15 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [ olefile ]
-    ++ lib.optionals (lib.versionAtLeast version "8.2.0") [ defusedxml ];
+    ++ optionals (versionAtLeast version "8.2.0") [ defusedxml ];
 
   nativeCheckInputs = [ pytestCheckHook numpy ];
 
   nativeBuildInputs = [ setuptools ];
 
   buildInputs = [ freetype libjpeg openjpeg libimagequant zlib libtiff libwebp libxcrypt tcl lcms2 ]
-    ++ lib.optionals (lib.versionAtLeast version "7.1.0") [ libxcb ]
-    ++ lib.optionals (isPyPy) [ tk libX11 ];
+    ++ optionals (versionAtLeast version "7.1.0") [ libxcb ]
+    ++ optionals (isPyPy) [ tk libX11 ];
 
   # NOTE: we use LCMS_ROOT as WEBP root since there is not other setting for webp.
   # NOTE: The Pillow install script will, by default, add paths like /usr/lib
@@ -70,7 +95,7 @@ buildPythonPackage rec {
             s|self\.disable_platform_guessing = None|self.disable_platform_guessing = True|g ;'
     export LDFLAGS="$LDFLAGS -L${libwebp}/lib"
     export CFLAGS="$CFLAGS -I${libwebp}/include"
-  '' + lib.optionalString (lib.versionAtLeast version "7.1.0") ''
+  '' + optionalString (versionAtLeast version "7.1.0") ''
     export LDFLAGS="$LDFLAGS -L${libxcb}/lib"
     export CFLAGS="$CFLAGS -I${libxcb.dev}/include"
   '';
