From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] luminanceHDR: fix build with openexr 3
Date: Sat, 06 Jan 2024 03:20:05 +0000
Message-ID: <279061.patch.a58fc789256d@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/a58fc789256d1c66968b5bf2040a3134c35837e7
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/luminance-hdr/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/luminance-hdr/default.nix b/pkgs/applications/graphics/luminance-hdr/default.nix
index 53d127857617..12dc64d098d1 100644
--- a/pkgs/applications/graphics/luminance-hdr/default.nix
+++ b/pkgs/applications/graphics/luminance-hdr/default.nix
@@ -1,6 +1,6 @@
-{ lib, mkDerivation, cmake, fetchFromGitHub, fetchpatch, pkg-config
+{ lib, mkDerivation, cmake, fetchFromGitHub, fetchpatch, fetchurl, pkg-config
 , boost, exiv2, fftwFloat, gsl
-, ilmbase, lcms2, libraw, libtiff, openexr
+, lcms2, libraw, libtiff, openexr
 , qtbase, qtdeclarative, qttools, qtwebengine, eigen
 }:
 
@@ -21,13 +21,15 @@ mkDerivation rec {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/luminancehdr/-/raw/2e4a7321c7d20a52da104f4aa4dc76ac7224d94b/exiv2-0.28.patch";
       hash = "sha256-Hj+lqAd5VuTjmip8Po7YiGOWWDxnu4IMXOiEFBukXpk=";
     })
+    (fetchurl {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/luminancehdr/-/raw/9d79fc89fed4726163502eb9767bab218dbfbb95/luminancehdr-openexr3.patch";
+      hash = "sha256-i8yuUvf0+BVCCIhNCw4oJofXDriqm2O5sUOwzhW8jjA=";
+    })
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
-
   buildInputs = [
     qtbase qtdeclarative qttools qtwebengine eigen
-    boost exiv2 fftwFloat gsl ilmbase lcms2 libraw libtiff openexr
+    boost exiv2 fftwFloat gsl lcms2 libraw libtiff openexr
   ];
 
   nativeBuildInputs = [ cmake pkg-config ];
