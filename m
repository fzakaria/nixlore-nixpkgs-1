From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qrencode: adopt, cleanup
Date: Tue, 24 Jun 2025 03:03:51 +0000
Message-ID: <419438.patch.da0a6aee0f64@nixpkgs.nixlore.dev>
In-Reply-To: <419438@nixpkgs.nixlore.dev>
References: <419438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419438/commits/da0a6aee0f6499233683bf49acc17a4a55b8de5e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Switched `rev` to `tag`.
* Added `passthru.updateScript`
* Removed `with lib;` from `meta`
* Updated `meta.description` and `meta.longDescription` to reflect that there is a CLI tool too.
* Adopted.

(cherry picked from commit 9d644e7eedb4abfb24b34185f9c27bfd1a99fb6f)
---
 pkgs/by-name/qr/qrencode/package.nix | 29 +++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/qr/qrencode/package.nix b/pkgs/by-name/qr/qrencode/package.nix
index feb29facbfdc..81c6e516c1c2 100644
--- a/pkgs/by-name/qr/qrencode/package.nix
+++ b/pkgs/by-name/qr/qrencode/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   pkg-config,
   libpng,
   libiconv,
@@ -22,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "fukuchi";
     repo = "libqrencode";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nbrmg9SqCqMrLE7WCfNEzMV/eS9UVCKCrjBrGMzAsLk";
   };
 
@@ -48,22 +49,28 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  passthru.tests = finalAttrs.finalPackage.overrideAttrs (_: {
-    configureFlags = [ "--with-tests" ];
-    doCheck = true;
-  });
+  passthru = {
+    tests = finalAttrs.finalPackage.overrideAttrs {
+      configureFlags = [ "--with-tests" ];
+      doCheck = true;
+    };
+    updateScript = nix-update-script { };
+  };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://fukuchi.org/works/qrencode/";
-    description = "C library for encoding data in a QR Code symbol";
+    description = "C library and command line tool for encoding data in a QR Code symbol";
     longDescription = ''
       Libqrencode is a C library for encoding data in a QR Code symbol,
       a kind of 2D symbology that can be scanned by handy terminals
-      such as a mobile phone with CCD.
+      such as a smartphone.
+
+      The library also contains qrencode, a command-line utility to output
+      QR Code images in various formats.
     '';
-    license = licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = platforms.all;
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.mdaniels5757 ];
+    platforms = lib.platforms.all;
     mainProgram = "qrencode";
   };
 })
