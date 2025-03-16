From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages.nccl: fix build with CUDA 12.8 / GCC 14
Date: Sun, 16 Mar 2025 22:12:39 +0000
Message-ID: <390509.patch.526c37b4071f@nixpkgs.nixlore.dev>
In-Reply-To: <390509@nixpkgs.nixlore.dev>
References: <390509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390509/commits/526c37b4071fb56fd90d9dcfa76e479c26950671
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/nccl/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/nccl/default.nix b/pkgs/development/cuda-modules/nccl/default.nix
index 00026d97e69f..46d2fffebd06 100644
--- a/pkgs/development/cuda-modules/nccl/default.nix
+++ b/pkgs/development/cuda-modules/nccl/default.nix
@@ -65,9 +65,16 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-unused-function" ];
 
-  postPatch = ''
-    patchShebangs ./src/device/generate.py
-  '';
+  postPatch =
+    ''
+      patchShebangs ./src/device/generate.py
+    ''
+    # CUDA 12.8 uses GCC 14 and we need to bump C++ standard to C++14
+    # in order to work with new constexpr handling
+    + lib.optionalString (cudaAtLeast "12.8") ''
+      substituteInPlace ./makefiles/common.mk \
+        --replace-fail "-std=c++11" "-std=c++14"
+    '';
 
   makeFlags =
     [
