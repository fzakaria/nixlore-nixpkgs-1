From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argyllcms: refactor and fix build on darwin
Date: Mon, 15 Jul 2024 09:38:15 +0000
Message-ID: <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
In-Reply-To: <327321@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321/commits/ce54abfe00b1cb4dcd268089ba1a0c7c015c5fcd
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/argyllcms/default.nix | 213 +++++++++++-----------
 1 file changed, 103 insertions(+), 110 deletions(-)

diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
index d7ff4c790cc4..cf9333cc6408 100644
--- a/pkgs/tools/graphics/argyllcms/default.nix
+++ b/pkgs/tools/graphics/argyllcms/default.nix
@@ -1,28 +1,47 @@
 {
+  lib,
   stdenv,
   fetchzip,
   jam,
   unzip,
+  # writeText,
+  buildPackages,
+  substituteAll,
+  writeScript,
+
+  # Common deps
+  openssl,
+  libtiff,
+  libjpeg,
+  libpng,
+  libusb1,
+
+  # Linux specific
   libX11,
   libXxf86vm,
   libXrandr,
   libXinerama,
   libXrender,
   libXext,
-  libtiff,
-  libjpeg,
-  libpng,
   libXScrnSaver,
-  writeText,
   libXdmcp,
   libXau,
-  lib,
-  openssl,
-  buildPackages,
-  substituteAll,
-  writeScript,
+
+  # MacOS specific
+  darwin,
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks)
+    AppKit
+    AudioToolbox
+    Carbon
+    Cocoa
+    CoreFoundation
+    IOKit
+    ;
+in
+
 stdenv.mkDerivation rec {
   pname = "argyllcms";
   version = "3.2.0";
@@ -39,6 +58,41 @@ stdenv.mkDerivation rec {
     unzip
   ];
 
+  buildInputs =
+    [
+      libtiff
+      libjpeg
+      libpng
+      openssl
+      libusb1
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      libX11
+      libXxf86vm
+      libXrandr
+      libXinerama
+      libXext
+      libXrender
+      libXScrnSaver
+      libXdmcp
+      libXau
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      AppKit
+      AudioToolbox
+      Carbon
+      Cocoa
+      CoreFoundation
+      IOKit
+    ];
+
+  buildFlags = [ "all" ];
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "REFSUBDIR=share/argyllcms"
+  ];
+
   patches = lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
     # Build process generates files by compiling and then invoking an executable.
     substituteAll {
@@ -47,120 +101,60 @@ stdenv.mkDerivation rec {
     }
   );
 
-  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    substituteInPlace Jambase \
-      --replace "-m64" ""
-  '';
-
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
+  postPatch = ''
+      substituteInPlace Makefile --replace-fail "-j 3" "-j $NIX_BUILD_CORES"
+      substituteInPlace Jamtop --replace-fail "EXIT Unable" "ECHO Unable"
 
-        # Compile in graph plotting code (Not fully implemented)
-        USE_PLOT = true ;		# [true]
+      # Keep udev rules
+      mkdir udev-rules
+      mv usb/*.rules udev-rules
 
-        JPEGLIB = ;
-        JPEGINC = ;
-        HAVE_JPEG = true ;
+      # Remove bundled libraries, making the build fail if not provided externally
+      rm -rf tiff jpeg png usb zlib
 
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
+      export AR="$AR rusc"
 
-        SSLLIB = ;
-        SSLINC = ;
-        HAVE_SSL = true ;
+      cat "$extraJamtopPath" >> Jamtop
+  '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    substituteInPlace Jambase --replace-fail "-m64" ""
+  '';
 
-        LINKFLAGS +=
-          ${lib.concatStringsSep " " (map (x: "-L${x}/lib") buildInputs)}
-          -lrt -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss
-          -ljpeg -ltiff -lpng -lssl ;
+  extraJamtop =
+    let
+      commonLinkFlags = "-ljpeg -lpng -ltiff -lusb-1.0 -lz -lssl";
+      markPresent = name: ''
+        HAVE_${name} = true ;
+        ${name}INC = ;
+        ${name}LIB = ;
       '';
     in
     ''
-      cp ${jamTop} Jamtop
-      substituteInPlace Makefile --replace "-j 3" "-j $NIX_BUILD_CORES"
-      # Remove tiff, jpg and png to be sure the nixpkgs-provided ones are used
-      rm -rf tiff jpg png
-
-      export AR="$AR rusc"
+      ${markPresent "JPEG"}
+      ${markPresent "PNG"}
+      ${markPresent "SSL"}
+      ${markPresent "TIFF"}
+      ${markPresent "Z"}
+      ${markPresent "ZLIB"}
+
+      ${lib.optionalString stdenv.isLinux ''
+        LINKFLAGS = ${lib.concatMapStringsSep " " (dep: "-L${lib.getOutput "lib" dep}/lib") buildInputs} ;
+        LINKFLAGS += -ldl -lrt ${commonLinkFlags} ;
+        GUILINKFLAGS = -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss ;
+      ''}
+
+      ${lib.optionalString stdenv.isDarwin ''
+        LINKFLAGS += ${commonLinkFlags} ;
+      ''}
     '';
 
-  buildInputs = [
-    libtiff
-    libjpeg
-    libpng
-    libX11
-    libXxf86vm
-    libXrandr
-    libXinerama
-    libXext
-    libXrender
-    libXScrnSaver
-    libXdmcp
-    libXau
-    openssl
-  ];
-
-  buildFlags = [ "all" ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  passAsFile = [ "extraJamtop" ];
 
-  # Install udev rules, but remove lines that set up the udev-acl
-  # stuff, since that is handled by udev's own rules (70-udev-acl.rules)
   postInstall = ''
-    rm -v $out/bin/License.txt
-    mkdir -p $out/etc/udev/rules.d
-    sed -i '/udev-acl/d' usb/55-Argyll.rules
-    cp -v usb/55-Argyll.rules $out/etc/udev/rules.d/
-
     sed -i -e 's/^CREATED .*/CREATED "'"$(date -d @$SOURCE_DATE_EPOCH)"'"/g' $out/share/argyllcms/RefMediumGamut.gam
 
+    ${lib.optionalString stdenv.isLinux ''
+      install -Dm444 udev-rules/55-Argyll.rules $out/etc/udev/rules.d/55-Argyll.rules
+    ''}
   '';
 
   passthru = {
@@ -182,6 +176,5 @@ stdenv.mkDerivation rec {
     description = "Color management system (compatible with ICC)";
     license = licenses.gpl3;
     maintainers = [ ];
-    platforms = platforms.linux;
   };
 }
