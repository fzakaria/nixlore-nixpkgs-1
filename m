From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] monado: add Ultraleap support
Date: Wed, 08 May 2024 15:23:30 +0000
Message-ID: <310138.patch.58b365d9e04d@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138/commits/58b365d9e04d2b9a281cd090af66e1f622276e63
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mo/monado/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 9930e8fca566..3df390eb7ac3 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -54,6 +54,7 @@
   zlib,
   zstd,
   nixosTests,
+  ultraleap-hand-tracking-service,
   cudaPackages,
   enableCuda ? config.cudaSupport,
   # Set as 'false' to build monado without service support, i.e. allow VR
@@ -62,6 +63,7 @@
   # https://gitlab.freedesktop.org/monado/monado/-/blob/master/doc/targets.md#xrt_feature_service-disabled
   serviceSupport ? true,
   tracingSupport ? false,
+  ultraleapSupport ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -88,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
   #  - DRIVER_DEPTHAI - Needs depthai-core https://github.com/luxonis/depthai-core (See https://github.com/NixOS/nixpkgs/issues/292618)
   #  - DRIVER_ILLIXR - needs ILLIXR headers https://github.com/ILLIXR/ILLIXR (See https://github.com/NixOS/nixpkgs/issues/292661)
   #  - DRIVER_ULV2 - Needs proprietary Leapmotion SDK https://api.leapmotion.com/documentation/v2/unity/devguide/Leap_SDK_Overview.html (See https://github.com/NixOS/nixpkgs/issues/292624)
-  #  - DRIVER_ULV5 - Needs proprietary Leapmotion SDK https://api.leapmotion.com/documentation/v2/unity/devguide/Leap_SDK_Overview.html (See https://github.com/NixOS/nixpkgs/issues/292624)
 
   buildInputs =
     [
@@ -136,6 +137,9 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals tracingSupport [
       tracy
+    ]
+    ++ lib.optionals ultraleapSupport [
+      ultraleap-hand-tracking-service
     ];
 
   patches = [
