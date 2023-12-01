From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gamescope: 3.12.5 -> 3.13.19
Date: Fri, 01 Dec 2023 11:15:46 +0000
Message-ID: <271422.patch.7bea5ce38c12@nixpkgs.nixlore.dev>
In-Reply-To: <271422@nixpkgs.nixlore.dev>
References: <271422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271422/commits/7bea5ce38c121831311a5b1c41f2ff13d1e2f49f
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../window-managers/gamescope/default.nix     | 24 +++++++++++++++----
 .../gamescope/use-pkgconfig.patch             |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
index 99ecf86e20a1..bb2fadd46a41 100644
--- a/pkgs/applications/window-managers/gamescope/default.nix
+++ b/pkgs/applications/window-managers/gamescope/default.nix
@@ -28,18 +28,28 @@
 , wlroots
 , libliftoff
 , libdisplay-info
+, spirv-headers
 , lib
 , makeBinaryWrapper
 }:
 let
   pname = "gamescope";
-  version = "3.12.5";
+  version = "3.13.19";
 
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
+    owner = "crosire";
+    repo = "reshade";
+    rev = "5c8b8f0993a46fcd2f471181b002fb7f549c33c5";
+    hash = "sha256-73xoFoZeCIToxC42IdpMCEqajDM0JBEDSVfsZ4VUuQQ=";
   };
 in
 stdenv.mkDerivation {
@@ -49,7 +59,7 @@ stdenv.mkDerivation {
     owner = "ValveSoftware";
     repo = "gamescope";
     rev = "refs/tags/${version}";
-    hash = "sha256-u4pnKd5ZEC3CS3E2i8E8Wposd8Tu4ZUoQXFmr0runwE=";
+    hash = "sha256-US9S97ce8WuEi6mk2yyi9etsUNPUH2ypPTxdaMXM7cI=";
   };
 
   patches = [
@@ -74,6 +84,7 @@ stdenv.mkDerivation {
   buildInputs = [
     xorg.libXdamage
     xorg.libXcomposite
+    xorg.libXcursor
     xorg.libXrender
     xorg.libXext
     xorg.libXxf86vm
@@ -102,7 +113,6 @@ stdenv.mkDerivation {
     stb
     hwdata
     openvr
-    vkroots
     libdisplay-info
   ];
 
@@ -111,6 +121,10 @@ stdenv.mkDerivation {
   postUnpack = ''
     rm -rf source/subprojects/vkroots
     ln -s ${vkroots} source/subprojects/vkroots
+    rm -rf source/src/reshade
+    ln -s ${reshade} source/src/reshade
+    rm -rf source/thirdparty/SPIRV-Headers
+    ln -s ${spirv-headers} source/thirdparty/SPIRV-Headers
   '';
 
   # --debug-layers flag expects these in the path
diff --git a/pkgs/applications/window-managers/gamescope/use-pkgconfig.patch b/pkgs/applications/window-managers/gamescope/use-pkgconfig.patch
index 29345952433e..77a984313f95 100644
--- a/pkgs/applications/window-managers/gamescope/use-pkgconfig.patch
+++ b/pkgs/applications/window-managers/gamescope/use-pkgconfig.patch
@@ -6,6 +6,6 @@ index 1311784..77043ac 100644
    default_options: [
      'cpp_std=c++14',
      'warning_level=2',
--    'force_fallback_for=wlroots,libliftoff',
+-    'force_fallback_for=wlroots,libliftoff,vkroots',
    ],
  )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a5a6f9df840..0cffecae097d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1827,7 +1827,7 @@ with pkgs;
   };
 
   gamescope = callPackage ../applications/window-managers/gamescope {
-    wlroots = wlroots_0_16;
+    wlroots = wlroots_0_17;
   };
 
   gay = callPackage ../tools/misc/gay {  };
