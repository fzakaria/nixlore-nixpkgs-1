From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages_latest.nvidiaPackages: do not apply patchesOpen to priority
Date: Wed, 22 Jan 2025 13:51:55 +0000
Message-ID: <375838.patch.2221b83704e8@nixpkgs.nixlore.dev>
In-Reply-To: <375838@nixpkgs.nixlore.dev>
References: <375838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375838/commits/2221b83704e8bb72d3d318a74813acb9d6148b34
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 1c11334d002c..edb99de0e407 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -187,17 +187,7 @@ let
       else
         throw "nvidia-x11 does not support platform ${stdenv.hostPlatform.system}";
 
-    patches =
-      if libsOnly then
-        null
-      else
-        (
-          patches
-          ++ (builtins.map (rewritePatch {
-            from = "kernel-open";
-            to = "kernel";
-          }) patchesOpen)
-        );
+    patches = if libsOnly then null else patches;
     inherit prePatch postPatch patchFlags;
     inherit preInstall postInstall;
     inherit version useGLVND useProfiles;
