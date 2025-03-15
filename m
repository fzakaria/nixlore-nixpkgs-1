From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arpack-mpi: remove unnecessary __darwinAllowLocalNetworking
Date: Sat, 15 Mar 2025 03:46:39 +0000
Message-ID: <390006.patch.d98aba8b68fe@nixpkgs.nixlore.dev>
In-Reply-To: <390006@nixpkgs.nixlore.dev>
References: <390006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390006/commits/d98aba8b68fea4ba6470aeaa7d5c475ed8c59998
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpack/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index edda493f34b3..931fd42da9c6 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   # a couple tests fail when run in parallel
   doCheck = true;
   enableParallelChecking = false;
-  __darwinAllowLocalNetworking = true;
 
   env = lib.optionalAttrs useAccel {
     # Without these flags some tests will fail / segfault when using Accelerate
