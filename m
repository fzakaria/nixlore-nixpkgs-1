From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] blender: remove legacy darwin sdk stubs
Date: Sat, 03 May 2025 09:45:48 +0000
Message-ID: <403854.patch.4f477c2ffe68@nixpkgs.nixlore.dev>
In-Reply-To: <403854@nixpkgs.nixlore.dev>
References: <403854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403854/commits/4f477c2ffe68cecac4b8926fa261f43bb0a39e5b
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 10 ----------
 pkgs/top-level/all-packages.nix     |  7 -------
 2 files changed, 17 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 89a9826a2c67..e1230cc648d1 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -1,9 +1,4 @@
 {
-  Cocoa,
-  CoreGraphics,
-  ForceFeedback,
-  OpenAL,
-  OpenGL,
   SDL,
   addDriverRunpath,
   alembic,
@@ -282,11 +277,6 @@ stdenv'.mkDerivation (finalAttrs: {
         ]
       else
         [
-          Cocoa
-          CoreGraphics
-          ForceFeedback
-          OpenAL
-          OpenGL
           SDL
           # blender chooses Metal features based on runtime system version
           # lets use the latest SDK and let Blender handle falling back on older systems.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef569893d3f7..8a3cf1969514 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13633,13 +13633,6 @@ with pkgs;
 
   blender = callPackage ../by-name/bl/blender/package.nix {
     python3Packages = python311Packages;
-    inherit (darwin.apple_sdk.frameworks)
-      Cocoa
-      CoreGraphics
-      ForceFeedback
-      OpenAL
-      OpenGL
-      ;
   };
 
   blender-hip = blender.override { hipSupport = true; };
