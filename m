From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gamescope: use finalAttrs
Date: Fri, 01 Dec 2023 11:15:47 +0000
Message-ID: <271422.patch.82c9c372777c@nixpkgs.nixlore.dev>
In-Reply-To: <271422@nixpkgs.nixlore.dev>
References: <271422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271422/commits/82c9c372777ce12e669a9a4384f7ef45a253b091
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../window-managers/gamescope/default.nix     | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
index bb2fadd46a41..8dc68a41583d 100644
--- a/pkgs/applications/window-managers/gamescope/default.nix
+++ b/pkgs/applications/window-managers/gamescope/default.nix
@@ -32,10 +32,17 @@
 , lib
 , makeBinaryWrapper
 }:
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "gamescope";
   version = "3.13.19";
 
+  src = fetchFromGitHub {
+    owner = "ValveSoftware";
+    repo = "gamescope";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-US9S97ce8WuEi6mk2yyi9etsUNPUH2ypPTxdaMXM7cI=";
+  };
+
   vkroots = fetchFromGitHub {
     owner = "Joshua-Ashton";
     repo = "vkroots";
@@ -51,16 +58,6 @@ let
     rev = "5c8b8f0993a46fcd2f471181b002fb7f549c33c5";
     hash = "sha256-73xoFoZeCIToxC42IdpMCEqajDM0JBEDSVfsZ4VUuQQ=";
   };
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "ValveSoftware";
-    repo = "gamescope";
-    rev = "refs/tags/${version}";
-    hash = "sha256-US9S97ce8WuEi6mk2yyi9etsUNPUH2ypPTxdaMXM7cI=";
-  };
 
   patches = [
     ./use-pkgconfig.patch
@@ -118,11 +115,12 @@ stdenv.mkDerivation {
 
   outputs = [ "out" "lib" ];
 
+  # HACK: We should ideally use pkg-config for all of these, but Gamescope doesn't look for (most of) these using pkg-config
   postUnpack = ''
     rm -rf source/subprojects/vkroots
-    ln -s ${vkroots} source/subprojects/vkroots
+    ln -s ${finalAttrs.vkroots} source/subprojects/vkroots
     rm -rf source/src/reshade
-    ln -s ${reshade} source/src/reshade
+    ln -s ${finalAttrs.reshade} source/src/reshade
     rm -rf source/thirdparty/SPIRV-Headers
     ln -s ${spirv-headers} source/thirdparty/SPIRV-Headers
   '';
@@ -146,4 +144,4 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     mainProgram = "gamescope";
   };
-}
+})
