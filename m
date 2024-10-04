From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove empty build inputs
Date: Fri, 04 Oct 2024 16:49:29 +0000
Message-ID: <346467.patch.d6ca5ed2875f@nixpkgs.nixlore.dev>
In-Reply-To: <346467@nixpkgs.nixlore.dev>
References: <346467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346467/commits/d6ca5ed2875fb6530b344287e1b420a03684de72
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done with

```sh
regex='\s*(nativeBuild|build|check|nativeCheck)Inputs *= *\[ *\];'
rg "^$regex$" -l | xe sd "\n\n$regex\n" "\n"
rg "^$regex$" -l | xe sd "\n$regex\n" "\n"
rg "^$regex$" -l | xe sd "\n$regex\n" "\n"
```
---
 pkgs/applications/misc/nanoblogger/default.nix                  | 2 --
 .../virtualization/virtualbox/guest-additions/default.nix       | 1 -
 pkgs/by-name/od/odoo15/package.nix                              | 2 --
 pkgs/development/libraries/arguments/default.nix                | 1 -
 pkgs/development/libraries/audio/lv2/default.nix                | 2 --
 pkgs/development/libraries/dotconf/default.nix                  | 1 -
 pkgs/development/libraries/libbdplus/default.nix                | 2 --
 pkgs/development/libraries/libtar/default.nix                   | 1 -
 pkgs/development/libraries/qt-5/modules/qtgamepad.nix           | 1 -
 pkgs/development/libraries/tk/generic.nix                       | 1 -
 pkgs/development/python-modules/apeye-core/default.nix          | 2 --
 pkgs/development/python-modules/consolekit/default.nix          | 2 --
 pkgs/development/python-modules/deprecation-alias/default.nix   | 2 --
 pkgs/development/python-modules/dist-meta/default.nix           | 2 --
 pkgs/development/python-modules/dom-toml/default.nix            | 2 --
 pkgs/development/python-modules/domdf-python-tools/default.nix  | 2 --
 pkgs/development/python-modules/handy-archives/default.nix      | 2 --
 pkgs/development/python-modules/pyproject-parser/default.nix    | 2 --
 pkgs/development/python-modules/shippinglabel/default.nix       | 2 --
 pkgs/development/python-modules/whey-pth/default.nix            | 2 --
 pkgs/development/python-modules/whey/default.nix                | 2 --
 pkgs/development/tools/misc/tet/default.nix                     | 2 --
 pkgs/tools/filesystems/snapraid/default.nix                     | 2 --
 pkgs/tools/misc/enjarify/default.nix                            | 2 --
 pkgs/tools/networking/samplicator/default.nix                   | 1 -
 pkgs/tools/system/dcfldd/default.nix                            | 2 --
 26 files changed, 45 deletions(-)

diff --git a/pkgs/applications/misc/nanoblogger/default.nix b/pkgs/applications/misc/nanoblogger/default.nix
index 102991f00256..587bf4ac4d7c 100644
--- a/pkgs/applications/misc/nanoblogger/default.nix
+++ b/pkgs/applications/misc/nanoblogger/default.nix
@@ -9,8 +9,6 @@ stdenv.mkDerivation rec {
     sha256 = "09mv52a5f0h3das8x96irqyznm69arfskx472b7w3b9q4a2ipxbq";
   };
 
-  buildInputs = [ ];
-
   installPhase = ''
     mkdir -p $out/bin
     cp -r * $out
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index f3eea8a5c171..965cca829d84 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -31,7 +31,6 @@ in stdenv.mkDerivation {
     env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -Wno-error=implicit-function-declaration";
 
     nativeBuildInputs = [ patchelf makeWrapper virtualBoxNixGuestAdditionsBuilder ] ++ kernel.moduleBuildDependencies;
-    buildInputs = [ ];
 
     buildPhase = ''
       runHook preBuild
diff --git a/pkgs/by-name/od/odoo15/package.nix b/pkgs/by-name/od/odoo15/package.nix
index 0ea859435e9e..ca2a1444a02c 100644
--- a/pkgs/by-name/od/odoo15/package.nix
+++ b/pkgs/by-name/od/odoo15/package.nix
@@ -17,8 +17,6 @@ let
           hash = "sha256-WnRbsy/PJcotZqY9mJPLadrYqkXykOVifLIbDyNf4s4=";
         };
 
-        nativeBuildInputs = [ ];
-
         nativeCheckInputs = with self; [ pytestCheckHook pillow ];
       });
       flask = super.flask.overridePythonAttrs (old: rec {
diff --git a/pkgs/development/libraries/arguments/default.nix b/pkgs/development/libraries/arguments/default.nix
index 524e00dc5a76..2924c5cf585c 100644
--- a/pkgs/development/libraries/arguments/default.nix
+++ b/pkgs/development/libraries/arguments/default.nix
@@ -14,7 +14,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ ];
 
   #cmakeFlags = [ "-DLIBMINC_DIR=${libminc}/lib" "-DBICPL_DIR=${bicpl}/lib" ];
 
diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
index c9ddffbff227..7ee51d55bccf 100644
--- a/pkgs/development/libraries/audio/lv2/default.nix
+++ b/pkgs/development/libraries/audio/lv2/default.nix
@@ -26,8 +26,6 @@ stdenv.mkDerivation rec {
     ninja
   ];
 
-  buildInputs = [ ];
-
   mesonFlags = [
     # install validators to $dev
     "--bindir=${placeholder "dev"}/bin"
diff --git a/pkgs/development/libraries/dotconf/default.nix b/pkgs/development/libraries/dotconf/default.nix
index 389ce72a6846..eda770f7e090 100644
--- a/pkgs/development/libraries/dotconf/default.nix
+++ b/pkgs/development/libraries/dotconf/default.nix
@@ -12,7 +12,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ ];
 
   meta = with lib; {
     description = "Configuration parser library";
diff --git a/pkgs/development/libraries/libbdplus/default.nix b/pkgs/development/libraries/libbdplus/default.nix
index 5c2255a50a62..d52ca4fca284 100644
--- a/pkgs/development/libraries/libbdplus/default.nix
+++ b/pkgs/development/libraries/libbdplus/default.nix
@@ -18,8 +18,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libgcrypt libgpg-error gettext ];
 
-  nativeBuildInputs = [ ];
-
   meta = with lib; {
     homepage = "http://www.videolan.org/developers/libbdplus.html";
     description = "Library to access BD+ protected Blu-Ray disks";
diff --git a/pkgs/development/libraries/libtar/default.nix b/pkgs/development/libraries/libtar/default.nix
index 83bb0708110b..6a9f3d4a50a7 100644
--- a/pkgs/development/libraries/libtar/default.nix
+++ b/pkgs/development/libraries/libtar/default.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     ];
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ ];
 
   meta = with lib; {
     description = "C library for manipulating POSIX tar files";
diff --git a/pkgs/development/libraries/qt-5/modules/qtgamepad.nix b/pkgs/development/libraries/qt-5/modules/qtgamepad.nix
index 8d0a0e2177fa..c83e41be2af8 100644
--- a/pkgs/development/libraries/qt-5/modules/qtgamepad.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtgamepad.nix
@@ -4,7 +4,6 @@ qtModule {
   pname = "qtgamepad";
   propagatedBuildInputs = [ qtbase qtdeclarative ]
     ++ lib.optional stdenv.hostPlatform.isDarwin GameController;
-  buildInputs = [ ];
   nativeBuildInputs = [ pkg-config ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 232ae01abbfd..8094ed169fa3 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -42,7 +42,6 @@ tcl.mkTclDerivation {
     ++ lib.optional enableAqua "--enable-aqua";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ];
 
   propagatedBuildInputs = [
     libXft
diff --git a/pkgs/development/python-modules/apeye-core/default.nix b/pkgs/development/python-modules/apeye-core/default.nix
index 3a6d8cbec834..d86560254517 100644
--- a/pkgs/development/python-modules/apeye-core/default.nix
+++ b/pkgs/development/python-modules/apeye-core/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
     idna
   ];
 
-  nativeCheckInputs = [ ];
-
   meta = {
     description = "Core (offline) functionality for the apeye library.";
     homepage = "https://github.com/domdfcoding/apyey-core";
diff --git a/pkgs/development/python-modules/consolekit/default.nix b/pkgs/development/python-modules/consolekit/default.nix
index 45f3caf7d22a..3da148baf4df 100644
--- a/pkgs/development/python-modules/consolekit/default.nix
+++ b/pkgs/development/python-modules/consolekit/default.nix
@@ -31,8 +31,6 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = [ ];
-
   meta = {
     description = "Additional utilities for click.";
     homepage = "https://pypi.org/project/consolekit";
diff --git a/pkgs/development/python-modules/deprecation-alias/default.nix b/pkgs/development/python-modules/deprecation-alias/default.nix
index da60ac253a23..0d97bb0b4413 100644
--- a/pkgs/development/python-modules/deprecation-alias/default.nix
+++ b/pkgs/development/python-modules/deprecation-alias/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
     packaging
   ];
 
-  nativeCheckInputs = [ ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
diff --git a/pkgs/development/python-modules/dist-meta/default.nix b/pkgs/development/python-modules/dist-meta/default.nix
index 6b7520440a3d..a6d6119429c5 100644
--- a/pkgs/development/python-modules/dist-meta/default.nix
+++ b/pkgs/development/python-modules/dist-meta/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
     packaging
   ];
 
-  nativeCheckInputs = [ ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
diff --git a/pkgs/development/python-modules/dom-toml/default.nix b/pkgs/development/python-modules/dom-toml/default.nix
index 36dafc9a86cc..99ff069ce49f 100644
--- a/pkgs/development/python-modules/dom-toml/default.nix
+++ b/pkgs/development/python-modules/dom-toml/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage rec {
     tomli
   ];
 
-  nativeCheckInputs = [ ];
-
   meta = {
     description = "Dom's tools for Tom's Obvious, Minimal Language.";
     homepage = "https://github.com/domdfcoding/dom_toml";
diff --git a/pkgs/development/python-modules/domdf-python-tools/default.nix b/pkgs/development/python-modules/domdf-python-tools/default.nix
index bf73369c19c3..832674256a0e 100644
--- a/pkgs/development/python-modules/domdf-python-tools/default.nix
+++ b/pkgs/development/python-modules/domdf-python-tools/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = [ ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
diff --git a/pkgs/development/python-modules/handy-archives/default.nix b/pkgs/development/python-modules/handy-archives/default.nix
index 079d2bc99555..6bafb066cb57 100644
--- a/pkgs/development/python-modules/handy-archives/default.nix
+++ b/pkgs/development/python-modules/handy-archives/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
     [
     ];
 
-  nativeCheckInputs = [ ];
-
   meta = {
     description = "Some handy archive helpers for Python.";
     homepage = "https://github.com/domdfcoding/handy-archives";
diff --git a/pkgs/development/python-modules/pyproject-parser/default.nix b/pkgs/development/python-modules/pyproject-parser/default.nix
index 246146a1c5a2..a3b6ca4b0319 100644
--- a/pkgs/development/python-modules/pyproject-parser/default.nix
+++ b/pkgs/development/python-modules/pyproject-parser/default.nix
@@ -34,8 +34,6 @@ buildPythonPackage rec {
     shippinglabel
     typing-extensions
   ];
-
-  nativeCheckInputs = [ ];
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
diff --git a/pkgs/development/python-modules/shippinglabel/default.nix b/pkgs/development/python-modules/shippinglabel/default.nix
index 5cb75872f870..c523714e4ff2 100644
--- a/pkgs/development/python-modules/shippinglabel/default.nix
+++ b/pkgs/development/python-modules/shippinglabel/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = [ ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
diff --git a/pkgs/development/python-modules/whey-pth/default.nix b/pkgs/development/python-modules/whey-pth/default.nix
index 44c490f28014..c40292ede641 100644
--- a/pkgs/development/python-modules/whey-pth/default.nix
+++ b/pkgs/development/python-modules/whey-pth/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
     whey
   ];
 
-  nativeCheckInputs = [ ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
diff --git a/pkgs/development/python-modules/whey/default.nix b/pkgs/development/python-modules/whey/default.nix
index 9c7cad7a1039..7c1aaec13e6c 100644
--- a/pkgs/development/python-modules/whey/default.nix
+++ b/pkgs/development/python-modules/whey/default.nix
@@ -41,8 +41,6 @@ buildPythonPackage rec {
     shippinglabel
   ];
 
-  nativeCheckInputs = [ ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
diff --git a/pkgs/development/tools/misc/tet/default.nix b/pkgs/development/tools/misc/tet/default.nix
index a3f5942a6bfd..45f1af60ecf9 100644
--- a/pkgs/development/tools/misc/tet/default.nix
+++ b/pkgs/development/tools/misc/tet/default.nix
@@ -9,8 +9,6 @@ stdenv.mkDerivation ({
     sha256 = "1j57hv56df38w249l595b8rsgmsyvjkbysai03a9724gax5jl9av" ;
   };
 
-  buildInputs = [ ];
-
   patchPhase = "chmod +x configure";
 
   configurePhase = "./configure -t lite";
diff --git a/pkgs/tools/filesystems/snapraid/default.nix b/pkgs/tools/filesystems/snapraid/default.nix
index e964f944d3a8..dfad444a3b71 100644
--- a/pkgs/tools/filesystems/snapraid/default.nix
+++ b/pkgs/tools/filesystems/snapraid/default.nix
@@ -27,8 +27,6 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
-  buildInputs = [ ];
-
   # SMART is only supported on Linux and requires the smartmontools package
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/snapraid \
diff --git a/pkgs/tools/misc/enjarify/default.nix b/pkgs/tools/misc/enjarify/default.nix
index 4e4f21430132..37daac6c06b3 100644
--- a/pkgs/tools/misc/enjarify/default.nix
+++ b/pkgs/tools/misc/enjarify/default.nix
@@ -24,8 +24,6 @@ stdenv.mkDerivation rec {
     chmod +x $out/bin/enjarify
   '';
 
-  buildInputs = [ ];
-
   meta = with lib; {
     description = "Tool for translating Dalvik bytecode to equivalent Java bytecode";
     homepage = "https://github.com/google/enjarify/";
diff --git a/pkgs/tools/networking/samplicator/default.nix b/pkgs/tools/networking/samplicator/default.nix
index 158cac0a734b..80349b170484 100644
--- a/pkgs/tools/networking/samplicator/default.nix
+++ b/pkgs/tools/networking/samplicator/default.nix
@@ -5,7 +5,6 @@ stdenv.mkDerivation rec {
   version = "1.3.8rc1";
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ ];
 
   src = fetchFromGitHub {
     owner = "sleinen";
diff --git a/pkgs/tools/system/dcfldd/default.nix b/pkgs/tools/system/dcfldd/default.nix
index 57ea989021b8..01439e6aa49b 100644
--- a/pkgs/tools/system/dcfldd/default.nix
+++ b/pkgs/tools/system/dcfldd/default.nix
@@ -9,8 +9,6 @@ stdenv.mkDerivation rec {
     sha256 = "1y6mwsvm75f5jzxsjjk0yhf8xnpmz6y8qvcxfandavx59lc3l57m";
   };
 
-  buildInputs = [ ];
-
   meta = with lib; {
     description = "Enhanced version of GNU dd";
 
