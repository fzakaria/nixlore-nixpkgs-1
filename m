From: "Conroy Cheers" <conroy@dromeda.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] cupy: make nccl optional
Date: Mon, 28 Oct 2024 03:32:04 +0000
Message-ID: <351805.patch.e2b56d216286@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805/commits/e2b56d216286e2277ec0b8b410f5e1ceb759ac12
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 50347f5b862f..f7205b527da6 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -18,11 +18,14 @@
 }:
 
 let
-  inherit (cudaPackages) cudnn nccl;
+  shouldUsePkg = pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
+
+  inherit (cudaPackages) cudnn;
 
   # Some packages are not available on all platforms
-  cuda_nvprof = cudaPackages.nvprof or null;
-  cutensor = cudaPackages.cutensor or null;
+  cuda_nvprof = shouldUsePkg (cudaPackages.nvprof or null);
+  cutensor = shouldUsePkg (cudaPackages.cutensor or null);
+  nccl = shouldUsePkg (cudaPackages.nccl or null);
 
   outpaths = with cudaPackages; [
       cuda_cccl # <nv/target>
