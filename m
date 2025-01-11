From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-required-mounts: Fix outdated option hardware.opengl
Date: Sat, 11 Jan 2025 08:32:39 +0000
Message-ID: <372861.patch.37e2a8099638@nixpkgs.nixlore.dev>
In-Reply-To: <372861@nixpkgs.nixlore.dev>
References: <372861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372861/commits/37e2a8099638c3da70ea2e51860d283433e8cace
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nix-required-mounts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index 5064d6aaf575..47019dafab8f 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -50,10 +50,10 @@ let
     pkgs.addDriverRunpath.driverLink
 
     # mesa:
-    config.hardware.opengl.package
+    config.hardware.graphics.package
 
     # nvidia_x11, etc:
-  ] ++ config.hardware.opengl.extraPackages; # nvidia_x11
+  ] ++ config.hardware.graphics.extraPackages; # nvidia_x11
 
   defaults = {
     nvidia-gpu.onFeatures = package.allowedPatterns.nvidia-gpu.onFeatures;
@@ -82,8 +82,8 @@ in
         default = { };
         defaultText = lib.literalExpression ''
           {
-            opengl.paths = config.hardware.opengl.extraPackages ++ [
-              config.hardware.opengl.package
+            opengl.paths = config.hardware.graphics.extraPackages ++ [
+              config.graphics.opengl.package
               pkgs.addDriverRunpath.driverLink
               "/dev/dri"
             ];
