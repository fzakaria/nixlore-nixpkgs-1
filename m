From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] vigra: fix build with openexr 3
Date: Sat, 06 Jan 2024 03:20:06 +0000
Message-ID: <279061.patch.b84fba97f6ec@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/b84fba97f6ecd95cd5b674b98c296dba5cac2663
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vigra/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index 320b43f0e51b..3a7c84cc3165 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -1,12 +1,12 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchurl
 , boost
 , cmake
 , fftw
 , fftwSinglePrec
 , hdf5
-, ilmbase
 , libjpeg
 , libpng
 , libtiff
@@ -28,7 +28,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-pFANoT00Wkh1/Dyd2x75IVTfyaoVA7S86tafUSr29Og=";
   };
 
-  env.NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
+  patches = [
+    # Support OpenEXR 3.x
+    # https://github.com/ukoethe/vigra/issues/496
+    (fetchurl {
+      url = "https://src.fedoraproject.org/rpms/vigra/raw/25fc581843ceffa0a7240cc5fed79f4af3fc94aa/f/vigra-openexr3.patch";
+      hash = "sha256-L6S7nEgR6duqIgg816+EAp6jKbzxiF/lGOThWJb/4Vw=";
+    })
+  ];
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
@@ -36,7 +43,6 @@ stdenv.mkDerivation rec {
     fftw
     fftwSinglePrec
     hdf5
-    ilmbase
     libjpeg
     libpng
     libtiff
