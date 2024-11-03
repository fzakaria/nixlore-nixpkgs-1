From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] portmod: 2.6.2 -> 2.8.0, fixed some other issue
Date: Sun, 03 Nov 2024 09:58:33 +0000
Message-ID: <353324.patch.3ea44ab84105@nixpkgs.nixlore.dev>
In-Reply-To: <353324@nixpkgs.nixlore.dev>
References: <353324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353324/commits/3ea44ab8410549491d2a4fa18f47e89f96e691e6
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmod/package.nix | 37 +++++++++++++++++++----------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index a0e7d38d178c..676d2338e3f1 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -3,29 +3,33 @@
 , cacert
 , fetchFromGitLab
 , git
-, imagemagick
 , openmw
+, jre
+, perl
 , python3Packages
 , rustPlatform
-, tes3cmd
-, tr-patcher
+, fontconfig
+, freetype
+, libX11
+, harfbuzz
+, fribidi
 }:
 
 let
-  version = "2.6.2";
+  version = "2.8.0";
 
   src = fetchFromGitLab {
     owner = "portmod";
     repo = "Portmod";
     rev = "v${version}";
-    hash = "sha256-ufr2guaPdCvI5JOicL/lTrT3t6UlaY1hEB2xbwzhw6A=";
+    hash = "sha256-SV0nwUA72vBnaelbErmrSERCWSnZjKUv9LSH4aT8klA=";
   };
 
-  portmod-rust = rustPlatform.buildRustPackage rec {
+  portmod-rust = rustPlatform.buildRustPackage {
     inherit src version;
     pname = "portmod-rust";
 
-    cargoHash = "sha256-sAjgGVVjgXaWbmN/eGEvatYjkHeFTZNX1GXFcJqs3GI=";
+    cargoHash = "sha256-+JFfbXAjWo8Cx1W7tcPCEBh7qbINjOZtsTjjM8pYevQ=";
 
     nativeBuildInputs = [
       python3Packages.python
@@ -38,14 +42,21 @@ let
     bubblewrap
     git
     python3Packages.virtualenv
-    tr-patcher
-    tes3cmd
-    imagemagick
     openmw
+    jre # to run tr-patcher
+    perl # to run tes3cmd
   ];
 
+  # Portmod fetch some binaries by itself, but seems to neglect a few common libraries (at least for ImageMagick)
+  extra-libs = [
+    fontconfig
+    freetype
+    libX11
+    harfbuzz
+    fribidi
+  ];
 in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   inherit src version;
 
   pname = "portmod";
@@ -82,6 +93,7 @@ python3Packages.buildPythonApplication rec {
     patool
     packaging
     fasteners
+    distutils
   ];
 
   nativeCheckInputs = with python3Packages; [
@@ -113,7 +125,8 @@ python3Packages.buildPythonApplication rec {
     cp ${portmod-rust}/lib/libportmod.so $out/${python3Packages.python.sitePackages}/portmodlib/portmod.so
 
     makeWrapperArgs+=("--prefix" "GIT_SSL_CAINFO" ":" "${cacert}/etc/ssl/certs/ca-bundle.crt" \
-      "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs }")
+      "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs }" \
+      "--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath extra-libs }")
   '';
 
   meta = with lib; {
