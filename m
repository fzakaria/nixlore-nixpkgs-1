From: "21CSM" <81891917+21CSM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesseract: 5.3.4 -> 5.4.1
Date: Thu, 25 Jul 2024 07:29:42 +0000
Message-ID: <329842.patch.4baaec994f63@nixpkgs.nixlore.dev>
In-Reply-To: <329842@nixpkgs.nixlore.dev>
References: <329842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329842/commits/4baaec994f63fc29b7c18543bb39b09bdd241cd4
X-GitHub-Login: 21CSM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tesseract-ocr/tesseract/compare/5.3.4...5.4.1

Changelog: https://github.com/tesseract-ocr/tesseract/blob/5.4.1/ChangeLog
---
 .../graphics/tesseract/tesseract5.nix         | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
index be81a3dd21c9..c691dc614801 100644
--- a/pkgs/applications/graphics/tesseract/tesseract5.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract5.nix
@@ -1,17 +1,29 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config
-, curl, leptonica, libarchive, libpng, libtiff, icu, pango, opencl-headers
-, Accelerate, CoreGraphics, CoreVideo
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, curl
+, leptonica
+, libarchive
+, libpng
+, libtiff
+, icu
+, pango
+, Accelerate
+, CoreGraphics
+, CoreVideo
 }:
 
 stdenv.mkDerivation rec {
   pname = "tesseract";
-  version = "5.3.4";
+  version = "5.4.1";
 
   src = fetchFromGitHub {
     owner = "tesseract-ocr";
     repo = "tesseract";
     rev = version;
-    sha256 = "sha256-IKxzDhSM+BPsKyQP3mADAkpRSGHs4OmdFIA+Txt084M=";
+    hash = "sha256-Yce9DVt1RJZkwN7ZlUE57eHm+cB9z7MbdFv8uCiGapo=";
   };
 
   enableParallelBuilding = true;
@@ -29,7 +41,6 @@ stdenv.mkDerivation rec {
     libtiff
     icu
     pango
-    opencl-headers
   ] ++ lib.optionals stdenv.isDarwin [
     Accelerate
     CoreGraphics
@@ -40,7 +51,7 @@ stdenv.mkDerivation rec {
     description = "OCR engine";
     homepage = "https://github.com/tesseract-ocr/tesseract";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ anselmschueler ];
+    maintainers = with lib.maintainers; [ anselmschueler _21CSM ];
     platforms = lib.platforms.unix;
     mainProgram = "tesseract";
   };
