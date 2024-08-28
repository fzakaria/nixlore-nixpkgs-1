From: "Lukas Werling" <lukas@lwrl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canon-cups-ufr2: 5.70 -> 5.90
Date: Wed, 28 Aug 2024 20:41:35 +0000
Message-ID: <338021.patch.3066eafe80ed@nixpkgs.nixlore.dev>
In-Reply-To: <338021@nixpkgs.nixlore.dev>
References: <338021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338021/commits/3066eafe80edff1e5e07de48dc33147b6344f73a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aea44d2f19311078531268063ba559e578c94e5e)
---
 pkgs/misc/cups/drivers/canon/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/cups/drivers/canon/default.nix b/pkgs/misc/cups/drivers/canon/default.nix
index 8614bdda2ab2..afee42090329 100644
--- a/pkgs/misc/cups/drivers/canon/default.nix
+++ b/pkgs/misc/cups/drivers/canon/default.nix
@@ -13,11 +13,9 @@
 , gdk-pixbuf
 , pango
 , cairo
-, coreutils
 , atk
 , pkg-config
 , libxml2
-, runtimeShell
 , libredirect
 , ghostscript
 , pkgs
@@ -32,13 +30,15 @@ let
   ld64 = "${stdenv.cc}/nix-support/dynamic-linker";
   libs = pkgs: lib.makeLibraryPath buildInputs;
 
-  version = "5.70";
-  dl = "8/0100007658/33";
+  version = "5.90";
+  dl = "8/0100007658/40";
+  suffix1 = "m17n";
+  suffix2 = "03";
 
   versionNoDots = builtins.replaceStrings [ "." ] [ "" ] version;
   src_canon = fetchurl {
-    url = "http://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-m17n-11.tar.gz";
-    hash = "sha256-d5VHlPpUPAr3RWVdQRdn42YLuVekOw1IaMFLVt1Iu7o=";
+    url = "http://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-${suffix1}-${suffix2}.tar.gz";
+    hash = "sha256-HvuRQYqkHRCwfajSJPridDcADq7VkYwBEo4qr9W5mqA=";
   };
 
   buildInputs = [ cups zlib jbigkit glib gtk3 libxml2 gdk-pixbuf pango cairo atk ];
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   postUnpack = ''
     (
       cd $sourceRoot
-      tar -xf Sources/cnrdrvcups-lb-${version}-1.11.tar.xz
+      tar -xf Sources/cnrdrvcups-lb-${version}-1.${suffix2}.tar.xz
       sed -ie "s@_prefix=/usr@_prefix=$out@" cnrdrvcups-common-${version}/allgen.sh
       sed -ie "s@_libdir=/usr/lib@_libdir=$out/lib@" cnrdrvcups-common-${version}/allgen.sh
       sed -ie "s@_bindir=/usr/bin@_bindir=$out/bin@" cnrdrvcups-common-${version}/allgen.sh
