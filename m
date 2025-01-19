From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcupsfilters: fix cross build, cleanup
Date: Sun, 19 Jan 2025 10:04:00 +0000
Message-ID: <374997.patch.af0fc9563de1@nixpkgs.nixlore.dev>
In-Reply-To: <374997@nixpkgs.nixlore.dev>
References: <374997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374997/commits/af0fc9563de1f59b42f3777fa7bfebd138ae0b44
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcupsfilters/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
index dfd17f890c47..22d497f098dd 100644
--- a/pkgs/by-name/li/libcupsfilters/package.nix
+++ b/pkgs/by-name/li/libcupsfilters/package.nix
@@ -7,6 +7,7 @@
   fontconfig,
   ghostscript,
   lcms2,
+  lib,
   libexif,
   libjpeg,
   libpng,
@@ -33,9 +34,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    cups
   ];
   buildInputs = [
+    cups
     dbus
     fontconfig
     ghostscript
@@ -50,9 +51,10 @@ stdenv.mkDerivation rec {
     qpdf
   ];
   configureFlags = [
-    "--with-mutool-path=${mupdf}/bin/mutool"
-    "--with-gs-path=${ghostscript}/bin/gs"
-    "--with-ippfind-path=${cups}/bin/ippfind"
+    "--with-cups-config=${lib.getExe' (lib.getDev cups) "cups-config"}"
+    "--with-mutool-path=${lib.getExe' mupdf "mutool"}"
+    "--with-gs-path=${lib.getExe ghostscript}"
+    "--with-ippfind-path=${lib.getExe' cups "ippfind"}"
     "--enable-imagefilters"
     "--with-test-font-path=${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
   ];
@@ -61,4 +63,11 @@ stdenv.mkDerivation rec {
     "CUPS_DATADIR=$(out)/share/cups"
     "CUPS_SERVERROOT=$(out)/etc/cups"
   ];
+
+  meta = {
+    homepage = "https://github.com/OpenPrinting/libcupsfilters";
+    description = "Backends, filters, and other software that was once part of the core CUPS distribution but is no longer maintained by Apple Inc";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+  };
 }
