From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tesseract: 5.3.4 -> 5.5.0
Date: Tue, 05 Nov 2024 20:23:03 +0000
Message-ID: <353902.patch.efad6261977a@nixpkgs.nixlore.dev>
In-Reply-To: <353902@nixpkgs.nixlore.dev>
References: <353902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353902/commits/efad6261977a853c42bc262e695fa11f6c56b900
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/tesseract5.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
index 4915c759287a..22059873e4bb 100644
--- a/pkgs/applications/graphics/tesseract/tesseract5.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract5.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   autoreconfHook,
   pkg-config,
   curl,
@@ -11,7 +12,6 @@
   libtiff,
   icu,
   pango,
-  opencl-headers,
   Accelerate,
   CoreGraphics,
   CoreVideo,
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tesseract";
-  version = "5.3.4";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "tesseract-ocr";
     repo = "tesseract";
     rev = version;
-    sha256 = "sha256-IKxzDhSM+BPsKyQP3mADAkpRSGHs4OmdFIA+Txt084M=";
+    sha256 = "sha256-qyckAQZs3gR1NBqWgE+COSKXhv3kPF+iHVQrt6OPi8s=";
   };
 
   enableParallelBuilding = true;
@@ -44,7 +44,6 @@ stdenv.mkDerivation rec {
       libtiff
       icu
       pango
-      opencl-headers
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       Accelerate
@@ -52,6 +51,7 @@ stdenv.mkDerivation rec {
       CoreVideo
     ];
 
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "OCR engine";
     homepage = "https://github.com/tesseract-ocr/tesseract";
