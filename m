From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k2pdfopt: reenable leptonica
Date: Mon, 30 Dec 2024 11:45:13 +0000
Message-ID: <369368.patch.3ecfcd5d988a@nixpkgs.nixlore.dev>
In-Reply-To: <369368@nixpkgs.nixlore.dev>
References: <369368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369368/commits/3ecfcd5d988aab4f17418df66c34a50d885fdd11
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Schwaighofer <mschwaig@users.noreply.github.com>
---
 pkgs/by-name/k2/k2pdfopt/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
index 8f1e5b64e9bd..110cc469c0a9 100644
--- a/pkgs/by-name/k2/k2pdfopt/package.nix
+++ b/pkgs/by-name/k2/k2pdfopt/package.nix
@@ -26,8 +26,9 @@
   # Tesseract support is currently broken
   # See: https://github.com/NixOS/nixpkgs/issues/368349
   enableTesseract ? false,
-  leptonica,
   tesseract5,
+  enableLeptonica ? true,
+  leptonica,
   opencl-headers,
   fetchDebianPatch,
 }:
@@ -256,10 +257,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional enableMuPDF mupdf_modded
     ++ lib.optional enableDJVU djvulibre
     ++ lib.optional enableGOCR gocr
-    ++ lib.optionals enableTesseract [
-      leptonica_modded
-      tesseract_modded
-    ];
+    ++ lib.optional enableTesseract tesseract_modded
+    ++ lib.optional (enableLeptonica || enableTesseract) leptonica_modded;
 
   dontUseCmakeBuildDir = true;
 
