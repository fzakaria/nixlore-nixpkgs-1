From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argyllcms: don't replace the Jamtop file
Date: Thu, 10 Oct 2024 09:21:54 +0000
Message-ID: <347700.patch.3b6ffef1c684@nixpkgs.nixlore.dev>
In-Reply-To: <347700@nixpkgs.nixlore.dev>
References: <347700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347700/commits/3b6ffef1c68438d2a64966c892bd572eaf4484b3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost everything in the default Jamtop (apart from the X11 paths) is
overridable.  This moves us closer to upstream by using the build
system's override functionality rather than including our own
replacement copy of Jamtop.  This will mean less churn when updating,
and possibly also better portability as the base Jamtop has stuff to
handle different OSes in it.
---
 pkgs/by-name/ar/argyllcms/package.nix | 121 ++++++++------------------
 1 file changed, 36 insertions(+), 85 deletions(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index f43067627022..6be38192886f 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -16,6 +16,7 @@
   writeText,
   libXdmcp,
   libXau,
+  xorgproto,
   lib,
   openssl,
   buildPackages,
@@ -51,84 +52,27 @@ stdenv.mkDerivation rec {
       --replace "-m64" ""
   '';
 
-  preConfigure =
-    let
-      # The contents of this file comes from the Jamtop file from the
-      # root of the ArgyllCMS distribution, rewritten to pick up Nixpkgs
-      # library paths. When ArgyllCMS is updated, make sure that changes
-      # in that file is reflected here.
-      jamTop = writeText "argyllcms_jamtop" ''
-        DESTDIR = "/" ;
-        REFSUBDIR = "share/argyllcms" ;
-
-        # Keep this DESTDIR anchored to Jamtop. PREFIX is used literally
-        ANCHORED_PATH_VARS = DESTDIR ;
-
-        # Tell standalone libraries that they are part of Argyll:
-        DEFINES += ARGYLLCMS ;
-
-        # enable serial instruments & support
-        USE_SERIAL = true ;
-
-        # enable fast serial instruments & support
-        USE_FAST_SERIAL = true ;                # (Implicit in USE_SERIAL too)
-
-        # enable USB instruments & support
-        USE_USB = true ;
-
-        # enable dummy Demo Instrument (only if code is available)
-        USE_DEMOINST = true ;
-
-        # enable Video Test Patch Generator and 3DLUT device support
-        # (V2.0.0 and above)
-        USE_VTPGLUT = false ;
-
-        # enable Printer device support
-        USE_PRINTER = false ;
-
-        # enable CMF Measurement device and accessory support (if present)
-        USE_CMFM = false ;
-
-        # Use ArgyllCMS version of libusb (deprecated - don't use)
-        USE_LIBUSB = false ;
-
-        # Compile in graph plotting code (Not fully implemented)
-        USE_PLOT = true ;		# [true]
-
-        JPEGLIB = ;
-        JPEGINC = ;
-        HAVE_JPEG = true ;
-
-        TIFFLIB = ;
-        TIFFINC = ;
-        HAVE_TIFF = true ;
-
-        PNGLIB = ;
-        PNGINC = ;
-        HAVE_PNG = true ;
-
-        ZLIB = ;
-        ZINC = ;
-        HAVE_Z = true ;
-
-        SSLLIB = ;
-        SSLINC = ;
-        HAVE_SSL = true ;
-
-        LINKFLAGS +=
-          ${lib.concatStringsSep " " (map (x: "-L${x}/lib") buildInputs)}
-          -lrt -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss
-          -ljpeg -ltiff -lpng -lssl ;
-      '';
-    in
-    ''
-      cp ${jamTop} Jamtop
-      substituteInPlace Makefile --replace "-j 3" "-j $NIX_BUILD_CORES"
-      # Remove tiff, jpg and png to be sure the nixpkgs-provided ones are used
-      rm -rf tiff jpg png
-
-      export AR="$AR rusc"
-    '';
+  preConfigure = ''
+    # Remove tiff, jpg and png to be sure the nixpkgs-provided ones are used
+    rm -rf tiff jpg png
+
+    substituteInPlace Jamtop \
+      --replace-fail /usr/X11R6/include ${lib.getDev xorgproto}/include \
+      --replace-fail /usr/X11R6/lib ${lib.getLib libX11}/lib
+
+    jamFlagsArray=(
+      -q -fJambase -j "$NIX_BUILD_CORES"
+      -s DESTDIR=/
+      -s REFSUBDIR=share/argyllcms
+      -s PREFIX="$out"
+      -s HAVE_JPEG=true
+      -s HAVE_TIFF=true
+      -s HAVE_PNG=true
+      -s HAVE_Z=true
+      -s HAVE_SSL=true
+      -s LINKFLAGS="-ljpeg -ltiff -lpng -lz -lssl"
+    export AR="$AR rusc"
+  '';
 
   buildInputs = [
     libtiff
@@ -146,15 +90,21 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
-  buildFlags = [ "all" ];
+  buildPhase = ''
+    runHook preBuild
 
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
+    jam "''${jamFlagsArray[@]}"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    jam "''${jamFlagsArray[@]}" install
 
-  # Install udev rules, but remove lines that set up the udev-acl
-  # stuff, since that is handled by udev's own rules (70-udev-acl.rules)
-  postInstall = ''
+    # Install udev rules, but remove lines that set up the udev-acl
+    # stuff, since that is handled by udev's own rules (70-udev-acl.rules)
     rm -v $out/bin/License.txt
     mkdir -p $out/etc/udev/rules.d
     sed -i '/udev-acl/d' usb/55-Argyll.rules
@@ -162,6 +112,7 @@ stdenv.mkDerivation rec {
 
     sed -i -e 's/^CREATED .*/CREATED "'"$(date -d @$SOURCE_DATE_EPOCH)"'"/g' $out/share/argyllcms/RefMediumGamut.gam
 
+    runHook postInstall
   '';
 
   passthru = {
