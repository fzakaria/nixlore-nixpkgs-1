From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itk: Adds RTK remote crate
Date: Fri, 01 Nov 2024 23:19:17 +0000
Message-ID: <353018.patch.ad6f3fbe3be3@nixpkgs.nixlore.dev>
In-Reply-To: <353018@nixpkgs.nixlore.dev>
References: <353018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353018/commits/ad6f3fbe3be32cf0112d2a05d104b3cd9a8f8dff
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/generic.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
index d4ece7d311ec..b569c84e4ed6 100644
--- a/pkgs/development/libraries/itk/generic.nix
+++ b/pkgs/development/libraries/itk/generic.nix
@@ -59,6 +59,13 @@ let
     hash = "sha256-MfaIA0xxA/pzUBSwnAevr17iR23Bo5iQO2cSyknS3o4=";
   };
 
+  rtkSrc = fetchFromGitHub {
+    owner = "RTKConsortium";
+    repo = "RTK";
+    rev = "583288b1898dedcfb5e4d602e31020b452971383";
+    hash = "sha256-1ItsLCRwRzGDSRe4xUDg09Hksu1nKichbWuM0YSVkbM=";
+  };
+
   # remove after next swig update:
   swigUnstable = swig.overrideAttrs ({
     version = "4.2.1-unstable-2024-08-19";
@@ -99,6 +106,7 @@ stdenv.mkDerivation {
     ln -sr ${itkGenericLabelInterpolatorSrc} Modules/External/ITKGenericLabelInterpolator
     ln -sr ${itkAdaptiveDenoisingSrc} Modules/External/ITKAdaptiveDenoising
     ln -sr ${itkSimpleITKFiltersSrc} Modules/External/ITKSimpleITKFilters
+    ln -sr ${rtkSrc} Modules/Remote/RTK
   '';
 
   cmakeFlags =
@@ -121,6 +129,7 @@ stdenv.mkDerivation {
       "-DModule_MGHIO=ON"
       "-DModule_AdaptiveDenoising=ON"
       "-DModule_GenericLabelInterpolator=ON"
+      "-DModule_RTK=ON"
     ]
     ++ lib.optionals enablePython [
       "-DITK_WRAP_PYTHON=ON"
