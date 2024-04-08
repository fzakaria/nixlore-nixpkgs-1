From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cuda-modules: format aliases
Date: Mon, 08 Apr 2024 23:45:31 +0000
Message-ID: <302694.patch.f59c48147110@nixpkgs.nixlore.dev>
In-Reply-To: <302694@nixpkgs.nixlore.dev>
References: <302694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302694/commits/f59c481471105444aeab7496e85d3c24d1275258
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/aliases.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
index 8a8c7e8bb6ae..bb260b798b69 100644
--- a/pkgs/development/cuda-modules/aliases.nix
+++ b/pkgs/development/cuda-modules/aliases.nix
@@ -6,7 +6,6 @@ let
     final.lib.warn "cudaPackages.${oldName} is deprecated, use ${newName} instead" newPkg;
 in
 {
-
   # Deprecated: an alias kept for compatibility. Consider removing after 24.05
   autoFixElfFiles = mkRenamed "autoFixElfFiles" "pkgs.autoFixElfFiles" final.pkgs.autoFixElfFiles; # Added 2024-03-30
   autoAddDriverRunpath =
@@ -18,7 +17,5 @@ in
   markForCudatoolkitRootHook =
     mkRenamed "markForCudatoolkitRootHook" "cudaPackages.markForCudatoolkitRoot"
       final.markForCudatoolkitRoot; # Added 2024-04-19
-  setupCudaHook =
-    mkRenamed "setupCudaHook" "cudaPackages.setupCuda"
-      final.setupCuda; # Added 2024-04-19
+  setupCudaHook = mkRenamed "setupCudaHook" "cudaPackages.setupCuda" final.setupCuda; # Added 2024-04-19
 }
