From: "Conroy Cheers" <conroy@dromeda.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] cupy: make cutensor optional
Date: Mon, 28 Oct 2024 03:32:03 +0000
Message-ID: <351805.patch.d5d82d47347e@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805/commits/d5d82d47347ea5d7f95c098ac3c7f135c720ce08
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 05bf4e15e1c5..50347f5b862f 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -18,10 +18,11 @@
 }:
 
 let
-  inherit (cudaPackages) cudnn cutensor nccl;
+  inherit (cudaPackages) cudnn nccl;
 
   # Some packages are not available on all platforms
   cuda_nvprof = cudaPackages.nvprof or null;
+  cutensor = cudaPackages.cutensor or null;
 
   outpaths = with cudaPackages; [
       cuda_cccl # <nv/target>
