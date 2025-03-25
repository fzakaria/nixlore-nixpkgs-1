From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] still not working :(
Date: Tue, 25 Mar 2025 14:45:07 +0000
Message-ID: <393101.patch.912c6bcf5828@nixpkgs.nixlore.dev>
In-Reply-To: <393101@nixpkgs.nixlore.dev>
References: <393101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393101/commits/912c6bcf5828745e1908ac91cbe65097a68d7b46
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fast-hadamard-transform/default.nix              | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fast-hadamard-transform/default.nix b/pkgs/development/python-modules/fast-hadamard-transform/default.nix
index 2040dc4228a2..e67e12179cf5 100644
--- a/pkgs/development/python-modules/fast-hadamard-transform/default.nix
+++ b/pkgs/development/python-modules/fast-hadamard-transform/default.nix
@@ -6,8 +6,10 @@
   config,
   setuptools,
   torch,
+  ninja,
+  wheel,
   cudaSupport ? config.cudaSupport,
-
+  autoAddDriverRunpath,
 }:
 
 assert cudaSupport -> torch.cudaSupport;
@@ -24,9 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-WFrjTQac+mUcVqW1QmDxbcXzYLU/YSgTnjgQHImpoTc=";
   };
 
-  nativeBuildInputs = lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
+  nativeBuildInputs = lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+    autoAddDriverRunpath
+  ];
   build-system = [
     setuptools
+    ninja
+    wheel
   ];
 
   dependencies = [
@@ -39,6 +46,7 @@ buildPythonPackage rec {
       FORCE_CUDA = cudaSupport;
     }
     // lib.optionalAttrs cudaSupport {
+      CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
       TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
     };
 
