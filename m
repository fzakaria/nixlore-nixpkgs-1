From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] indilib: remove with lib in meta
Date: Tue, 07 Jan 2025 17:59:20 +0000
Message-ID: <371870.patch.961866a87f82@nixpkgs.nixlore.dev>
In-Reply-To: <371870@nixpkgs.nixlore.dev>
References: <371870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371870/commits/961866a87f82db9e8af7c41eae1f7ead7571c2b9
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../astronomy/indilib/indi-3rdparty.nix       | 138 +++++++++---------
 1 file changed, 69 insertions(+), 69 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index f009aef6d5d4..4c965589baf7 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -109,13 +109,13 @@ let
             homepage = "https://www.indilib.org/";
             description = "Third party drivers for the INDI astronomical software suite";
             changelog = "https://github.com/indilib/indi-3rdparty/releases/tag/v${version}";
-            license = licenses.lgpl2Plus;
-            maintainers = with maintainers; [
+            license = lib.licenses.lgpl2Plus;
+            maintainers = with lib.maintainers; [
               hjones2199
               sheepforce
               returntoreality
             ];
-            platforms = platforms.linux;
+            platforms = lib.platforms.linux;
           }
           // meta;
       }
@@ -123,9 +123,9 @@ let
 
   libahp-gt = buildIndi3rdParty {
     pname = "libahp-gt";
-    meta = with lib; {
-      license = licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
     };
   };
 
@@ -137,8 +137,8 @@ let
       urjtag
       libftdi1
     ];
-    meta = with lib; {
-      license = licenses.unfreeRedistributable;
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
       broken = true;
       platforms = [ ];
     };
@@ -146,9 +146,9 @@ let
 
   libaltaircam = buildIndi3rdParty {
     pname = "libaltaircam";
-    meta = with lib; {
-      license = licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
@@ -161,9 +161,9 @@ let
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
     cmakeFlags = [ "-DCONF_DIR=etc/" ];
-    meta = with lib; {
-      license = licenses.mpl20;
-      platforms = platforms.linux;
+    meta = {
+      license = lib.licenses.mpl20;
+      platforms = lib.platforms.linux;
     };
   };
 
@@ -181,9 +181,9 @@ let
       (lib.getLib stdenv.cc.cc)
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
-      license = licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
     };
   };
 
@@ -191,9 +191,9 @@ let
     pname = "libastroasis";
     buildInputs = [ (lib.getLib stdenv.cc.cc) ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
-      license = licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
@@ -206,18 +206,18 @@ let
       libdc1394
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
-      license = licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ i686 ++ arm;
     };
   };
 
   libbressercam = buildIndi3rdParty {
     pname = "libbressercam";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
-      license = licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+    meta = {
+      license = lib.licenses.unfreeRedistributable;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
@@ -233,9 +233,9 @@ let
       libusb1
     ];
 
-    meta = with lib; {
-      license = licenses.bsd2;
-      platforms = platforms.linux;
+    meta = {
+      license = lib.licenses.bsd2;
+      platforms = lib.platforms.linux;
     };
   };
 
@@ -245,9 +245,9 @@ let
       indilib
       libusb1
     ];
-    meta = with lib; {
-      license = licenses.bsd2;
-      platforms = platforms.linux;
+    meta = {
+      license = lib.licenses.bsd2;
+      platforms = lib.platforms.linux;
     };
   };
 
@@ -258,27 +258,27 @@ let
       libusb1
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm ++ i686;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm ++ i686;
     };
   };
 
   libmallincam = buildIndi3rdParty {
     pname = "libmallincam";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
   libmeadecam = buildIndi3rdParty {
     pname = "libmeadecam";
     buildInputs = [ libusb1 ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.lgpl21Only;
-      platforms = platforms.linux;
+      platforms = lib.platforms.linux;
     };
   };
 
@@ -286,36 +286,36 @@ let
     pname = "libmicam";
     buildInputs = [ libusb1 ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm ++ i686;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm ++ i686;
     };
   };
 
   libnncam = buildIndi3rdParty {
     pname = "libnncam";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
   libogmacam = buildIndi3rdParty {
     pname = "libogmacam";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
   libomegonprocam = buildIndi3rdParty {
     pname = "libomegonprocam";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
@@ -323,8 +323,8 @@ let
   libpigpiod = buildIndi3rdParty {
     pname = "libpigpiod";
     buildInputs = [ indilib ];
-    meta = with lib; {
-      license = licenses.unlicense;
+    meta = {
+      license = lib.licenses.unlicense;
       broken = true;
       platforms = [ ];
     };
@@ -340,9 +340,9 @@ let
 
     buildInputs = [ indilib ];
 
-    meta = with lib; {
-      license = licenses.lgpl3Plus;
-      platforms = platforms.linux;
+    meta = {
+      license = lib.licenses.lgpl3Plus;
+      platforms = lib.platforms.linux;
     };
   };
 
@@ -360,9 +360,9 @@ let
       systemd
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
@@ -389,9 +389,9 @@ let
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
 
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
@@ -402,9 +402,9 @@ let
       indilib
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = platforms.linux;
+      platforms = lib.platforms.linux;
     };
   };
 
@@ -415,9 +415,9 @@ let
       libusb1
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ i686 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ i686 ++ arm;
     };
   };
 
@@ -436,18 +436,18 @@ let
     buildInputs = [ libusb1 ];
     nativeBuildInputs = [ autoPatchelfHook ];
 
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
   libstarshootg = buildIndi3rdParty {
     pname = "libstarshootg";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
@@ -458,27 +458,27 @@ let
       libusb1
     ];
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm ++ i686;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm ++ i686;
     };
   };
 
   libtoupcam = buildIndi3rdParty {
     pname = "libtoupcam";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
   libtscam = buildIndi3rdParty {
     pname = "libtscam";
     nativeBuildInputs = [ autoPatchelfHook ];
-    meta = with lib; {
+    meta = {
       license = lib.licenses.unfreeRedistributable;
-      platforms = with platforms; x86_64 ++ aarch64 ++ arm;
+      platforms = with lib.platforms; x86_64 ++ aarch64 ++ arm;
     };
   };
 
