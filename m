From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luminance-hdr: switch to openexr_3
Date: Wed, 22 Jan 2025 13:53:48 +0000
Message-ID: <375839.patch.2e54a1ae997a@nixpkgs.nixlore.dev>
In-Reply-To: <375839@nixpkgs.nixlore.dev>
References: <375839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375839/commits/2e54a1ae997a255396c87b971f3a6962d0c2ed8b
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/luminance-hdr/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/graphics/luminance-hdr/default.nix b/pkgs/applications/graphics/luminance-hdr/default.nix
index e12bca037461..0fc47cc564fb 100644
--- a/pkgs/applications/graphics/luminance-hdr/default.nix
+++ b/pkgs/applications/graphics/luminance-hdr/default.nix
@@ -9,11 +9,10 @@
   exiv2,
   fftwFloat,
   gsl,
-  ilmbase,
   lcms2,
   libraw,
   libtiff,
-  openexr,
+  openexr_3,
   qtbase,
   qtdeclarative,
   qttools,
@@ -40,8 +39,6 @@ mkDerivation rec {
     })
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
-
   buildInputs = [
     qtbase
     qtdeclarative
@@ -52,11 +49,10 @@ mkDerivation rec {
     exiv2
     fftwFloat
     gsl
-    ilmbase
     lcms2
     libraw
     libtiff
-    openexr
+    openexr_3
   ];
 
   nativeBuildInputs = [
