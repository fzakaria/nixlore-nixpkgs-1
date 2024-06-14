From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3Packages.torch: move magma selection to caller
Date: Fri, 14 Jun 2024 03:48:18 +0000
Message-ID: <319711.patch.9870f2adfeeb@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711/commits/9870f2adfeebe2f6ad06923ce7fb63077a55b9e8
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 11 +----------
 pkgs/top-level/python-packages.nix                |  8 ++++++++
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 08697098db10..139a62715a66 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -9,16 +9,7 @@
   cudaPackages,
   cudnn ? null,
   autoAddDriverRunpath,
-  effectiveMagma ?
-    if cudaSupport then
-      magma-cuda-static
-    else if rocmSupport then
-      magma-hip
-    else
-      magma,
   magma,
-  magma-hip,
-  magma-cuda-static,
   # Use the system NCCL as long as we're targeting CUDA on a supported platform.
   useSystemNccl ? (cudaSupport && !cudaPackages.nccl.meta.unsupported || rocmSupport),
   MPISupport ? false,
@@ -536,7 +527,7 @@ buildPythonPackage rec {
     ]
     ++ optionals cudaSupport cudaBuildInputs
     ++ optionals rocmSupport [ rocmPackages.llvm.openmp ]
-    ++ optionals (cudaSupport || rocmSupport) [ effectiveMagma ]
+    ++ optionals (cudaSupport || rocmSupport) [ magma ]
     ++ optionals isLinux [ numactl ]
     ++ optionals isDarwin [
       Accelerate
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 31691ee6e5b5..8b0388785e4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15382,6 +15382,7 @@ self: super: with self; {
   toposort = callPackage ../development/python-modules/toposort { };
 
   torch = callPackage ../development/python-modules/torch rec {
+    inherit (pkgs.config) cudaSupport rocmSupport;
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate CoreServices;
     inherit (pkgs.darwin) libobjc;
 
@@ -15401,6 +15402,13 @@ self: super: with self; {
         cudaPackages.cudnn_8_9 or null
       else
         null;
+    magma =
+      if cudaSupport then
+        pkgs.magma-cuda-static
+      else if rocmSupport then
+        pkgs.magma-hip
+      else
+        pkgs.magma;
     rocmPackages = pkgs.rocmPackages_5;
   };
 
