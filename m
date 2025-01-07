From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Apply suggestions from code review
Date: Tue, 07 Jan 2025 11:34:29 +0000
Message-ID: <371759.patch.02699272a666@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/02699272a666e7da6203b27860352786c1d8b770
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ai/airwin2rack/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index b05786bef308..1af7e3df0c40 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -80,8 +80,8 @@ stdenv.mkDerivation {
       copyDesktopItems
     ]
     ++ lib.optionals enableVCVRack [
-      pkgs.jq
-      pkgs.zstd
+      jq
+      zstd
     ];
 
   buildInputs =
@@ -136,7 +136,7 @@ stdenv.mkDerivation {
     ]
     ++ lib.optionals enableVCVRack [
       (lib.cmakeBool "BUILD_RACK_PLUGIN" true)
-      "-DRACK_SDK_DIR=${vcvRackSdk}"
+      (lib.cmakeFeature "RACK_SDK_DIR" "${vcvRackSdk}")
     ];
 
   cmakeBuildType = "Release";
@@ -153,7 +153,9 @@ stdenv.mkDerivation {
   preConfigure = lib.optionalString enableVCVRack ''export RACK_DIR=${vcvRackSdk}'';
 
   buildPhase = ''
+    runHook preBuild
     cmake --build . --target awcons-products ${lib.optionalString enableVCVRack "build_plugin"} --parallel $NIX_BUILD_CORES
+    runHook postBuild
   '';
 
   installPhase = ''
