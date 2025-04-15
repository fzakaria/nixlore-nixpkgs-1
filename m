From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tesserocr: add patch, unbreak build
Date: Tue, 15 Apr 2025 19:08:21 +0000
Message-ID: <398949.patch.c4687d9a93f5@nixpkgs.nixlore.dev>
In-Reply-To: <398949@nixpkgs.nixlore.dev>
References: <398949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398949/commits/c4687d9a93f5e99e70d90554e7965239586d73ec
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tesserocr/default.nix      | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
index c54732a8826a..40c5dbfb49af 100644
--- a/pkgs/development/python-modules/tesserocr/default.nix
+++ b/pkgs/development/python-modules/tesserocr/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   lib,
 
   # build-system
@@ -29,6 +30,17 @@ buildPythonPackage rec {
     hash = "sha256-vlGNGxtf9UwRqtoeD9EpQlCepwWB4KizmipHOgstvTY=";
   };
 
+  patches = [
+    # Fix a broken test. The issue has been reported upstream at
+    # https://github.com/sirfz/tesserocr/issues/363
+    # Check the status of the issue before removing this patch at the next
+    # update.
+    (fetchpatch {
+      url = "https://github.com/sirfz/tesserocr/commit/78d9e8187bd4d282d572bd5221db2c69e560e017.patch";
+      hash = "sha256-s51s9EIV9AZT6UoqwTuQ8lOjToqwIIUkDLjsvCsyYFU=";
+    })
+  ];
+
   # https://github.com/sirfz/tesserocr/issues/314
   postPatch = ''
     sed -i '/allheaders.h/a\    pass\n\ncdef extern from "leptonica/pix_internal.h" nogil:' tesserocr/tesseract.pxd
@@ -55,12 +67,12 @@ buildPythonPackage rec {
     rm -rf tesserocr
   '';
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/sirfz/tesserocr/releases/tag/v${version}";
     description = "Simple, Pillow-friendly, wrapper around the tesseract-ocr API for Optical Character Recognition (OCR)";
     homepage = "https://github.com/sirfz/tesserocr";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mtrsk ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mtrsk ];
+    platforms = lib.platforms.unix;
   };
 }
