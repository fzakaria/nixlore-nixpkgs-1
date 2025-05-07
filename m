From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.autoAddCudaCompatRunpath: badPlatforms broken
Date: Wed, 07 May 2025 19:32:12 +0000
Message-ID: <405031.patch.f5c6c167f1c2@nixpkgs.nixlore.dev>
In-Reply-To: <405031@nixpkgs.nixlore.dev>
References: <405031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405031/commits/f5c6c167f1c278acba071a03309ffc3782e7759f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For consistency with other packages and for meta.unsupported
---
 .../autoAddCudaCompatRunpath/package.nix      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
index e94fbe485283..5dc6d64e6551 100644
--- a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
+++ b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
@@ -6,8 +6,6 @@
 {
   autoFixElfFiles,
   cuda_compat ? null,
-  flags,
-  lib,
   makeSetupHook,
 }:
 makeSetupHook {
@@ -15,13 +13,17 @@ makeSetupHook {
   propagatedBuildInputs = [ autoFixElfFiles ];
 
   substitutions = {
-    # Hotfix Ofborg evaluation
-    libcudaPath = if flags.isJetsonBuild then "${cuda_compat}/compat" else null;
+    libcudaPath = "${cuda_compat}/compat";
   };
 
-  meta.broken = !flags.isJetsonBuild;
-
-  # Pre-cuda_compat CUDA release:
-  meta.badPlatforms = lib.optionals (cuda_compat == null) lib.platforms.all;
-  meta.platforms = cuda_compat.meta.platforms or [ ];
+  meta =
+    let
+      # Handle `null`s in pre-`cuda_compat` releases,
+      # and `badPlatform`s for `!isJetsonBuild`.
+      platforms = cuda_compat.meta.platforms or [ ];
+      badPlatforms = cuda_compat.meta.badPlatforms or platforms;
+    in
+    {
+      inherit badPlatforms platforms;
+    };
 } ./auto-add-cuda-compat-runpath.sh
