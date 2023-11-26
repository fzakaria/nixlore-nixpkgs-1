From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.12.5 -> 3.13.8
Date: Sun, 26 Nov 2023 12:40:33 +0000
Message-ID: <270043.c1826773783@nixpkgs.nixlore.dev>
In-Reply-To: <270043@nixpkgs.nixlore.dev>
References: <270043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270043#issuecomment-1826773783
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have prepared a patch to add the new submodules as well as updating vkroots
```patch
From 408464924af21894f98fa3fd3cd4f3196c096473 Mon Sep 17 00:00:00 2001
From: Sefa Eyeoglu <contact@scrumplex.net>
Date: Sun, 26 Nov 2023 13:39:39 +0100
Subject: [PATCH] gamescope: update submodules

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../window-managers/gamescope/default.nix     | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
index fee7fc376e56..3ece4f0cb184 100644
--- a/pkgs/applications/window-managers/gamescope/default.nix
+++ b/pkgs/applications/window-managers/gamescope/default.nix
@@ -28,6 +28,7 @@
 , wlroots
 , libliftoff
 , libdisplay-info
+, spirv-headers
 , lib
 , makeBinaryWrapper
 }:
@@ -38,8 +39,17 @@ let
   vkroots = fetchFromGitHub {
     owner = "Joshua-Ashton";
     repo = "vkroots";
-    rev = "26757103dde8133bab432d172b8841df6bb48155";
-    hash = "sha256-eet+FMRO2aBQJcCPOKNKGuQv5oDIrgdVPRO00c5gkL0=";
+    rev = "d5ef31abc7cb5c69aee4bcb67b10dd543c1ff7ac";
+    hash = "sha256-gNlSEeqy8svxrcUt1gYBacpjzdnfKS89yb//DiiCVTw=";
+  };
+
+  # equivalent to Joshua-Ashton/reshade/9fdbea6892f9959fdc18095d035976c574b268b7
+  # See https://github.com/crosire/reshade/pull/267
+  reshade = fetchFromGitHub {
+    owner = "Joshua-Ashton";
+    repo = "reshade";
+    rev = "5c8b8f0993a46fcd2f471181b002fb7f549c33c5";
+    hash = "sha256-73xoFoZeCIToxC42IdpMCEqajDM0JBEDSVfsZ4VUuQQ=";
   };
 in
 stdenv.mkDerivation {
@@ -102,7 +112,6 @@ stdenv.mkDerivation {
     stb
     hwdata
     openvr
-    vkroots
     libdisplay-info
   ];
 
@@ -111,6 +120,10 @@ stdenv.mkDerivation {
   postUnpack = ''
     rm -rf source/subprojects/vkroots
     ln -s ${vkroots} source/subprojects/vkroots
+    rm -rf source/src/reshade
+    ln -s ${reshade} source/src/reshade
+    rm -rf source/thirdparty/SPIRV-Headers
+    ln -s ${spirv-headers} source/thirdparty/SPIRV-Headers
   '';
 
   # --debug-layers flag expects these in the path
-- 
2.42.0
```
