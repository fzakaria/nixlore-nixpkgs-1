From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: Add option for non-compressed 3D libraries
Date: Sat, 24 May 2025 13:17:14 +0000
Message-ID: <410513.patch.05a70ce88a0a@nixpkgs.nixlore.dev>
In-Reply-To: <410513@nixpkgs.nixlore.dev>
References: <410513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410513/commits/05a70ce88a0af0b740b2510714f0ee27a07e886a
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for better interoperability with other
distributions, e.g. Arch Linux, where they don't
compress the step files. Opening projects between
computers can now have a common base.

I made the un-compressed 3D files optional, but
available via an override. The old behavior is
preserved.
---
 .../science/electronics/kicad/default.nix     | 13 +++++++----
 .../science/electronics/kicad/libraries.nix   | 23 ++++++++++++++-----
 2 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 1c267d792f2c..f9078d69aa1a 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -32,7 +32,8 @@
   debug ? false,
   sanitizeAddress ? false,
   sanitizeThreads ? false,
-  with3d ? true,
+  with3dCompressed ? true, # Convert .step files to .stpZ
+  with3d ? false, # 3d files without compression, keep as .step
   withI18n ? true,
   srcs ? { },
 }:
@@ -175,7 +176,11 @@ in
 stdenv.mkDerivation rec {
 
   # Common libraries, referenced during runtime, via the wrapper.
-  passthru.libraries = callPackages ./libraries.nix { inherit libSrc; };
+  passthru.libraries = callPackages ./libraries.nix {
+    inherit libSrc;
+    inherit with3dCompressed;
+    inherit with3d;
+  };
   passthru.callPackage = newScope { inherit addonPath python3; };
   base = callPackage ./base.nix {
     inherit stable testing;
@@ -245,7 +250,7 @@ stdenv.mkDerivation rec {
       in
       [ "--set-default NIX_KICAD9_STOCK_DATA_PATH ${stockDataPath}" ]
     )
-    ++ optionals with3d [
+    ++ optionals (with3d || with3dCompressed) [
       "--set-default KICAD9_3DMODEL_DIR ${packages3d}/share/kicad/3dmodels"
     ]
     ++ optionals withNgspice [ "--prefix LD_LIBRARY_PATH : ${libngspice}/lib" ]
@@ -319,7 +324,7 @@ stdenv.mkDerivation rec {
         else
           "Open Source EDA suite, latest on master branch"
       )
-      + (lib.optionalString (!with3d) ", without 3D models");
+      + (lib.optionalString (!(with3d || with3dCompressed)) ", without 3D models");
     homepage = "https://www.kicad.org/";
     longDescription = ''
       KiCad is an open source software suite for Electronic Design Automation.
diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
index c0026d382dc8..18e4cb5deccf 100644
--- a/pkgs/applications/science/electronics/kicad/libraries.nix
+++ b/pkgs/applications/science/electronics/kicad/libraries.nix
@@ -6,6 +6,8 @@
   stepreduce,
   parallel,
   zip,
+  with3d,
+  with3dCompressed,
 }:
 let
   mkLib =
@@ -25,13 +27,22 @@ let
         zip
       ];
 
-      postInstall =
-        lib.optionalString (name == "packages3d") ''
-          find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
-        ''
-        + lib.optionalString (name == "footprints") ''
+      postInstall = lib.optionalString (name == "packages3d") (
+        lib.concatStringsSep "\n" (
+          lib.optional (with3dCompressed && !with3d) ''
+            find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
+          ''
+          ++ lib.optional (with3dCompressed && with3d) ''
+            find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {}'
+          ''
+          ++ lib.optional (!with3dCompressed && !with3d) ''
+            find $out -type f -name '*.step' | parallel 'stepreduce {} {}'
+          ''
+        )
+        + lib.optionalString (name == "footprints" && (with3dCompressed && !with3d)) ''
           grep -rl '\.step' $out | xargs sed -i 's/\.step/.stpZ/g'
-        '';
+        ''
+      );
 
       meta = {
         license = lib.licenses.cc-by-sa-40;
