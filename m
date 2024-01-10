From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/34] cuda-modules/setup-hooks/setup-cuda-hook: factor out cc access
Date: Wed, 10 Jan 2024 02:37:04 +0000
Message-ID: <279952.patch.77ea14bb7e1e@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/77ea14bb7e1ef4bb2a001b3387a314d65498981a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/setup-hooks/setup-cuda-hook/default.nix  | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/default.nix b/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/default.nix
index 6c5f299d4418..f36e9339de5c 100644
--- a/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/default.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook/default.nix
@@ -1,15 +1,17 @@
 # Currently propagated by cuda_nvcc or cudatoolkit, rather than used directly
 { backendStdenv, makeSetupHook }:
+let
+  inherit (backendStdenv) cc;
+in
 makeSetupHook
   {
     name = "setup-cuda-hook";
-
     substitutions = {
       # Required in addition to ccRoot as otherwise bin/gcc is looked up
       # when building CMakeCUDACompilerId.cu
-      ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
+      ccFullPath = "${cc}/bin/${cc.targetPrefix}c++";
       # Point NVCC at a compatible compiler
-      ccRoot = "${backendStdenv.cc}";
+      ccRoot = "${cc}";
       setupCudaHook = placeholder "out";
     };
   }
