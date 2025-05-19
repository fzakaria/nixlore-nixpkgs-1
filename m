From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencsg: 1.7.0 -> 1.8.1
Date: Mon, 19 May 2025 20:35:08 +0000
Message-ID: <408854.patch.748d64c23c97@nixpkgs.nixlore.dev>
In-Reply-To: <408854@nixpkgs.nixlore.dev>
References: <408854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408854/commits/748d64c23c97816964cedbfa348c55a6a79bac3e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/opencsg/default.nix | 30 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  4 +--
 2 files changed, 14 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/opencsg/default.nix b/pkgs/development/libraries/opencsg/default.nix
index df7ef53e02f5..160398456550 100644
--- a/pkgs/development/libraries/opencsg/default.nix
+++ b/pkgs/development/libraries/opencsg/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  cmake,
   libGLU,
   libGL,
   libglut,
@@ -9,19 +10,19 @@
   libXmu,
   libXext,
   libX11,
-  qmake,
   fixDarwinDylibNames,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.7.0";
+stdenv.mkDerivation (finalAttrs: {
   pname = "opencsg";
+  version = "1.8.1";
+
   src = fetchurl {
-    url = "http://www.opencsg.org/OpenCSG-${version}.tar.gz";
-    hash = "sha256-uJLezIGp5nwsTSXFOZ1XbY93w7DAUmBgZ0MkPIZTnfg=";
+    url = "http://www.opencsg.org/OpenCSG-${finalAttrs.version}.tar.gz";
+    hash = "sha256-r8wASontO8R4qeS6ObIPPVibJOI+J1tzg/kaWQ1NV8U=";
   };
 
-  nativeBuildInputs = [ qmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   buildInputs =
     [ glew ]
@@ -36,14 +37,9 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
-  preConfigure = ''
-    rm example/Makefile src/Makefile
-    qmakeFlags=("''${qmakeFlags[@]}" "INSTALLDIR=$out")
-  '';
-
   postInstall =
     ''
-      install -D copying.txt "$out/share/doc/opencsg/copying.txt"
+      install -D ../copying.txt "$out/share/doc/opencsg/copying.txt"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications
@@ -61,12 +57,12 @@ stdenv.mkDerivation rec {
       $app
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Constructive Solid Geometry library";
     mainProgram = "opencsgexample";
     homepage = "http://www.opencsg.org/";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.raskin ];
-    license = licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.raskin ];
+    license = lib.licenses.gpl2Plus;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e36badfce8b..78aad68d49b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9202,9 +9202,7 @@ with pkgs;
     };
   };
 
-  opencsg = callPackage ../development/libraries/opencsg {
-    inherit (qt5) qmake;
-  };
+  opencsg = callPackage ../development/libraries/opencsg { };
 
   opencv4 = callPackage ../development/libraries/opencv/4.x.nix {
     pythonPackages = python3Packages;
