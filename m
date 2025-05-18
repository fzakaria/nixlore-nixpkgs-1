From: "Break Yang" <breakds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Add missing cudaPackages libraries
Date: Sun, 18 May 2025 23:39:10 +0000
Message-ID: <408555.patch.818b179bde1c@nixpkgs.nixlore.dev>
In-Reply-To: <408555@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555/commits/818b179bde1cc7a360b817728525a3806f605c39
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flashinfer/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index d9f95a650a27..1600ab2c38a4 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -46,10 +46,16 @@ buildPythonPackage {
     cmake
     ninja
     (lib.getBin cudaPackages.cuda_nvcc)
-    (lib.getLib cudaPackages.cuda_cudart)
   ];
   dontUseCmakeConfigure = true;
 
+  buildInputs = [
+    cudaPackages.cuda_cudart
+    cudaPackages.libcublas
+    cudaPackages.cuda_cccl
+    cudaPackages.libcurand
+  ];
+
   postPatch = ''
     rmdir 3rdparty/cutlass
     ln -s ${src_cutlass} 3rdparty/cutlass
