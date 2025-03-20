From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netpbm: reformat with nixfmt
Date: Thu, 20 Mar 2025 14:53:11 +0000
Message-ID: <391581.patch.3e3ed21f2690@nixpkgs.nixlore.dev>
In-Reply-To: <391581@nixpkgs.nixlore.dev>
References: <391581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391581/commits/3e3ed21f2690b0279b67f48d1c389ec96ee261e1
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/netpbm/default.nix | 111 +++++++++++++------------
 1 file changed, 59 insertions(+), 52 deletions(-)

diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
index 103690caf3aa..d769f914ee5f 100644
--- a/pkgs/tools/graphics/netpbm/default.nix
+++ b/pkgs/tools/graphics/netpbm/default.nix
@@ -1,19 +1,20 @@
-{ lib
-, stdenv
-, fetchsvn
-, pkg-config
-, libjpeg
-, libpng
-, jbigkit
-, flex
-, zlib
-, perl
-, libxml2
-, makeWrapper
-, libtiff
-, enableX11 ? false
-, libX11
-, buildPackages
+{
+  lib,
+  stdenv,
+  fetchsvn,
+  pkg-config,
+  libjpeg,
+  libpng,
+  jbigkit,
+  flex,
+  zlib,
+  perl,
+  libxml2,
+  makeWrapper,
+  libtiff,
+  enableX11 ? false,
+  libX11,
+  buildPackages,
 }:
 
 stdenv.mkDerivation {
@@ -22,7 +23,11 @@ stdenv.mkDerivation {
   pname = "netpbm";
   version = "11.9.2";
 
-  outputs = [ "bin" "out" "dev" ];
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
 
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/netpbm/code/advanced";
@@ -46,7 +51,6 @@ stdenv.mkDerivation {
     jbigkit
   ] ++ lib.optional enableX11 libX11;
 
-
   strictDeps = true;
 
   enableParallelBuilding = true;
@@ -60,40 +64,43 @@ stdenv.mkDerivation {
       --replace '/sharedlink' '/lib'
   '';
 
-  configurePhase = ''
-    runHook preConfigure
-
-    cp config.mk.in config.mk
-
-    # Disable building static library
-    echo "STATICLIB_TOO = N" >> config.mk
-
-    # Enable cross-compilation
-    echo 'AR = ${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar' >> config.mk
-    echo 'CC = ${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc' >> config.mk
-    echo 'CC_FOR_BUILD = ${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc' >> config.mk
-    echo 'LD_FOR_BUILD = $(CC_FOR_BUILD)' >> config.mk
-    echo 'PKG_CONFIG = ${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config' >> config.mk
-    echo 'RANLIB = ${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib' >> config.mk
-
-    # Use libraries from Nixpkgs
-    echo "TIFFLIB = libtiff.so" >> config.mk
-    echo "TIFFLIB_NEEDS_JPEG = N" >> config.mk
-    echo "TIFFLIB_NEEDS_Z = N" >> config.mk
-    echo "JPEGLIB = libjpeg.so" >> config.mk
-    echo "JBIGLIB = libjbig.a" >> config.mk
-    # Insecure
-    echo "JASPERLIB = NONE" >> config.mk
-
-    # Fix path to rgb.txt
-    echo "RGB_DB_PATH = $out/share/netpbm/misc/rgb.txt" >> config.mk
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    echo "LDSHLIB=-dynamiclib -install_name $out/lib/libnetpbm.\$(MAJ).dylib" >> config.mk
-    echo "NETPBMLIBTYPE = dylib" >> config.mk
-    echo "NETPBMLIBSUFFIX = dylib" >> config.mk
-  '' + ''
-    runHook postConfigure
-  '';
+  configurePhase =
+    ''
+      runHook preConfigure
+
+      cp config.mk.in config.mk
+
+      # Disable building static library
+      echo "STATICLIB_TOO = N" >> config.mk
+
+      # Enable cross-compilation
+      echo 'AR = ${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar' >> config.mk
+      echo 'CC = ${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc' >> config.mk
+      echo 'CC_FOR_BUILD = ${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc' >> config.mk
+      echo 'LD_FOR_BUILD = $(CC_FOR_BUILD)' >> config.mk
+      echo 'PKG_CONFIG = ${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config' >> config.mk
+      echo 'RANLIB = ${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib' >> config.mk
+
+      # Use libraries from Nixpkgs
+      echo "TIFFLIB = libtiff.so" >> config.mk
+      echo "TIFFLIB_NEEDS_JPEG = N" >> config.mk
+      echo "TIFFLIB_NEEDS_Z = N" >> config.mk
+      echo "JPEGLIB = libjpeg.so" >> config.mk
+      echo "JBIGLIB = libjbig.a" >> config.mk
+      # Insecure
+      echo "JASPERLIB = NONE" >> config.mk
+
+      # Fix path to rgb.txt
+      echo "RGB_DB_PATH = $out/share/netpbm/misc/rgb.txt" >> config.mk
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      echo "LDSHLIB=-dynamiclib -install_name $out/lib/libnetpbm.\$(MAJ).dylib" >> config.mk
+      echo "NETPBMLIBTYPE = dylib" >> config.mk
+      echo "NETPBMLIBSUFFIX = dylib" >> config.mk
+    ''
+    + ''
+      runHook postConfigure
+    '';
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
