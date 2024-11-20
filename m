From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k2pdfopt: pin tesseract version
Date: Wed, 20 Nov 2024 22:53:26 +0000
Message-ID: <357698.patch.8657f42dcc38@nixpkgs.nixlore.dev>
In-Reply-To: <357698@nixpkgs.nixlore.dev>
References: <357698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357698/commits/8657f42dcc3835baf84d593716c1104eba03de64
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k2/k2pdfopt/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
index 82741bee591f..08771f9b1942 100644
--- a/pkgs/by-name/k2/k2pdfopt/package.nix
+++ b/pkgs/by-name/k2/k2pdfopt/package.nix
@@ -24,7 +24,8 @@
   gocr, # Disabled by default due to crashes
   enableTesseract ? true,
   leptonica,
-  tesseract,
+  tesseract5,
+  opencl-headers,
 }:
 
 # k2pdfopt is a pain to package. It requires modified versions of mupdf,
@@ -171,13 +172,19 @@ stdenv.mkDerivation rec {
           cp ${k2pdfopt_src}/tesseract_mod/openclwrapper.* src/opencl/
         '';
       };
-      tesseract_modded = tesseract.override {
-        tesseractBase = tesseract.tesseractBase.overrideAttrs (
+      tesseract_modded = tesseract5.override {
+        tesseractBase = tesseract5.tesseractBase.overrideAttrs (
           {
             patches ? [ ],
+            buildInputs ? [ ],
             ...
           }:
           {
+            pname = "tesseract-k2pdfopt";
+            version = tesseract_patch.src.rev;
+            src = tesseract_patch.src;
+            # opencl-headers were removed from tesseract in Version 5.4
+            buildInputs = buildInputs ++ [ opencl-headers ];
             patches = patches ++ [ tesseract_patch ];
             # Additional compilation fixes
             postPatch = ''
@@ -218,7 +225,7 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = lib.optionalString enableTesseract ''
-    wrapProgram $out/bin/k2pdfopt --set-default TESSDATA_PREFIX ${tesseract}/share/tessdata
+    wrapProgram $out/bin/k2pdfopt --set-default TESSDATA_PREFIX ${tesseract5}/share/tessdata
   '';
 
   meta = with lib; {
