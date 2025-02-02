From: "Conroy Cheers" <conroy@dromeda.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.cupy: make cuda_nvprof, cutensor and nccl optional
Date: Sun, 02 Feb 2025 22:25:11 +0000
Message-ID: <378958.patch.c26df0c165ac@nixpkgs.nixlore.dev>
In-Reply-To: <378958@nixpkgs.nixlore.dev>
References: <378958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378958/commits/c26df0c165ac0340d030cae36d6f7de7315f776c
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 525b593f23e5..1d7cf072fbcc 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   cython_0,
@@ -17,7 +18,15 @@
 }:
 
 let
-  inherit (cudaPackages) cudnn cutensor nccl;
+  inherit (cudaPackages) cudnn;
+
+  shouldUsePkg = pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
+
+  # some packages are not available on all platforms
+  cuda_nvprof = shouldUsePkg (cudaPackages.nvprof or null);
+  cutensor = shouldUsePkg (cudaPackages.cutensor or null);
+  nccl = shouldUsePkg (cudaPackages.nccl or null);
+
   outpaths = with cudaPackages; [
       cuda_cccl # <nv/target>
       cuda_cudart
