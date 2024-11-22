From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcsan2pdf: pin tesseract version
Date: Fri, 22 Nov 2024 14:44:57 +0000
Message-ID: <358158.patch.d45cc1f9005e@nixpkgs.nixlore.dev>
In-Reply-To: <358158@nixpkgs.nixlore.dev>
References: <358158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358158/commits/d45cc1f9005e0914dff060305a686d2c46077491
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gscan2pdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gscan2pdf/package.nix b/pkgs/by-name/gs/gscan2pdf/package.nix
index 62acb1713c17..b52d6b6c1d34 100644
--- a/pkgs/by-name/gs/gscan2pdf/package.nix
+++ b/pkgs/by-name/gs/gscan2pdf/package.nix
@@ -4,7 +4,7 @@
   # runtime dependencies
   imagemagick, libtiff, djvulibre, poppler_utils, ghostscript, unpaper, pdftk,
   # test dependencies
-  xvfb-run, liberation_ttf, file, tesseract }:
+  xvfb-run, liberation_ttf, file, tesseract3 }:
 
 perlPackages.buildPerlPackage rec {
   pname = "gscan2pdf";
@@ -99,7 +99,7 @@ perlPackages.buildPerlPackage rec {
 
     xvfb-run
     file
-    tesseract # tests are expecting tesseract 3.x precisely
+    tesseract3 # tests are expecting tesseract 3.x precisely
   ] ++ (with perlPackages; [
     TestPod
   ]);
