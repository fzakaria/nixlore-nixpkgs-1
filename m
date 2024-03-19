From: "Ulrik Strid" <ulrik@strid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ollama: Use rocmPackages_6 to onbreak rocm
Date: Tue, 19 Mar 2024 08:12:58 +0000
Message-ID: <297129.patch.4974a9f9ba34@nixpkgs.nixlore.dev>
In-Reply-To: <297129@nixpkgs.nixlore.dev>
References: <297129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297129/commits/4974a9f9ba3421210b47afca9838c554c727b049
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ollama/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index ce8586168316..38e41b661185 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -14,7 +14,7 @@
 , gcc12
 , clblast
 , libdrm
-, rocmPackages
+, rocmPackages_6
 , cudaPackages
 , linuxPackages
 , darwin
@@ -46,13 +46,13 @@ let
   enableCuda = validAccel && (acceleration == "cuda") && (warnIfNotLinux "cuda");
 
   rocmClang = linkFarm "rocm-clang" {
-    llvm = rocmPackages.llvm.clang;
+    llvm = rocmPackages_6.llvm.clang;
   };
   rocmPath = buildEnv {
     name = "rocm-path";
     paths = [
-      rocmPackages.rocm-device-libs
-      pkgs.rocmPackages.clr
+      rocmPackages_6.rocm-device-libs
+      pkgs.rocmPackages_6.clr
       rocmClang
     ];
   };
@@ -67,7 +67,7 @@ let
   };
 
   runtimeLibs = lib.optionals enableRocm [
-    rocmPackages.rocm-smi
+    rocmPackages_6.rocm-smi
   ] ++ lib.optionals enableCuda [
     linuxPackages.nvidia_x11
   ];
@@ -113,11 +113,11 @@ goBuild ((lib.optionalAttrs enableRocm {
     metalFrameworks;
 
   buildInputs = lib.optionals enableRocm [
-    rocmPackages.clr
-    rocmPackages.hipblas
-    rocmPackages.rocblas
-    rocmPackages.rocsolver
-    rocmPackages.rocsparse
+    rocmPackages_6.clr
+    rocmPackages_6.hipblas
+    rocmPackages_6.rocblas
+    rocmPackages_6.rocsolver
+    rocmPackages_6.rocsparse
     libdrm
   ] ++ lib.optionals enableCuda [
     cudaPackages.cuda_cudart
