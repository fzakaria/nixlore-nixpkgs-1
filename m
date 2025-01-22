From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vigra: unstable-2022-01-11 -> 1.12.1
Date: Wed, 22 Jan 2025 18:33:49 +0000
Message-ID: <375899.patch.6fb6149698d5@nixpkgs.nixlore.dev>
In-Reply-To: <375899@nixpkgs.nixlore.dev>
References: <375899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375899/commits/6fb6149698d5e6a99561682705d8dd5a5d2538aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29a144076ebfa1cf7523963d528240cf4a9e414c)
---
 pkgs/development/libraries/vigra/default.nix | 10 +++-------
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index 34bd608de8e2..b988daafaa39 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -7,7 +7,6 @@
   fftw,
   fftwSinglePrec,
   hdf5,
-  ilmbase,
   libjpeg,
   libpng,
   libtiff,
@@ -20,24 +19,21 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "vigra";
-  version = "unstable-2022-01-11";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "ukoethe";
     repo = "vigra";
-    rev = "093d57d15c8c237adf1704d96daa6393158ce299";
-    sha256 = "sha256-pFANoT00Wkh1/Dyd2x75IVTfyaoVA7S86tafUSr29Og=";
+    tag = "Version-${lib.replaceStrings [ "." ] [ "-" ] version}";
+    hash = "sha256-ZmHj1BSyoMBCuxI5hrRiBEb5pDUsGzis+T5FSX27UN8=";
   };
 
-  env.NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     boost
     fftw
     fftwSinglePrec
     hdf5
-    ilmbase
     libjpeg
     libpng
     libtiff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35759e1b450b..b3952909ac0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11112,6 +11112,7 @@ with pkgs;
 
   vigra = callPackage ../development/libraries/vigra {
     hdf5 = hdf5.override { usev110Api = true; };
+    openexr = openexr_3;
   };
 
   vte-gtk4 = vte.override {
