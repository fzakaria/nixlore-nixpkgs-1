From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pcl: build with `PCL_ENABLE_MARCHNATIVE=false`
Date: Wed, 15 Jan 2025 01:49:23 +0000
Message-ID: <373913.patch.e9911feb1f46@nixpkgs.nixlore.dev>
In-Reply-To: <373913@nixpkgs.nixlore.dev>
References: <373913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373913/commits/e9911feb1f46a8ff15f7e81e348bcceb05937331
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This defaults to true, which causes the CC wrappers to issue warnings:

warning: Skipping impure flag -march=native because
NIX_ENFORCE_NO_NATIVE is set
---
 pkgs/by-name/pc/pcl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 6a0e24a4a6f4..cd99ff04647c 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_CUDA" cudaSupport)
     (lib.cmakeBool "BUILD_GPU" cudaSupport)
+    (lib.cmakeBool "PCL_ENABLE_MARCHNATIVE" false)
     (lib.cmakeBool "WITH_CUDA" cudaSupport)
   ];
 
