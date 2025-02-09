From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] onnxruntime: Add support for openvino execution provider
Date: Sun, 09 Feb 2025 05:58:53 +0000
Message-ID: <380543.patch.a77b8c9b488b@nixpkgs.nixlore.dev>
In-Reply-To: <380543@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543/commits/a77b8c9b488bed6b82cef15badeb7217ff833579
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/onnxruntime/default.nix         | 21 ++++++++++++++-----
 .../python-modules/onnxruntime/default.nix    |  2 ++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 1f3c1144d8d3..14cf0c022028 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -25,6 +25,9 @@
 , pythonSupport ? true
 , cudaSupport ? config.cudaSupport
 , ncclSupport ? config.cudaSupport
+, openvino
+, openvinoSupport ? stdenv.isLinux
+, onnxruntime
 , cudaPackages ? {}
 }@inputs:
 
@@ -146,6 +149,8 @@ effectiveStdenv.mkDerivation rec {
   ]) ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
     Foundation
     libiconv
+  ] ++ lib.optionals openvinoSupport [
+    openvino
   ] ++ lib.optionals cudaSupport (with cudaPackages; [
     cuda_cccl # cub/cub.cuh
     libcublas # cublas_v2.h
@@ -194,6 +199,12 @@ effectiveStdenv.mkDerivation rec {
     "-Donnxruntime_USE_FULL_PROTOBUF=OFF"
     (lib.cmakeBool "onnxruntime_USE_CUDA" cudaSupport)
     (lib.cmakeBool "onnxruntime_USE_NCCL" (cudaSupport && ncclSupport))
+  ] ++ lib.optionals openvinoSupport [
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO" true)
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO_GPU" true)
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO_CPU" (effectiveStdenv.hostPlatform.system == "x86_64-linux"))
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO_NPU" (effectiveStdenv.hostPlatform.system == "x86_64-linux"))
+    (lib.cmakeFeature "OpenVINO_DIR" "${lib.getDev openvino}/runtime/cmake")
   ] ++ lib.optionals pythonSupport [
     "-Donnxruntime_ENABLE_PYTHON=ON"
   ] ++ lib.optionals cudaSupport [
@@ -203,12 +214,11 @@ effectiveStdenv.mkDerivation rec {
     (lib.cmakeFeature "onnxruntime_NVCC_THREADS" "1")
   ];
 
-  env = lib.optionalAttrs effectiveStdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error";
-  };
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
-  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox
-  doCheck = !(cudaSupport || effectiveStdenv.buildPlatform.system == "aarch64-linux");
+  # - aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox
+  # - enoent $out/lib/libonnxruntime_provider_shared.so when built with openvino support
+  doCheck = !(cudaSupport || openvinoSupport || effectiveStdenv.buildPlatform.system == "aarch64-linux");
 
   requiredSystemFeatures = lib.optionals cudaSupport [ "big-parallel" ];
 
@@ -243,6 +253,7 @@ effectiveStdenv.mkDerivation rec {
     protobuf = protobuf_21;
     tests = lib.optionalAttrs pythonSupport {
       python = python3Packages.onnxruntime;
+      withTests = onnxruntime.override { openvinoSupport = false; };
     };
   };
 
diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 1de9d7d92c42..a8e1b1508a70 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   autoPatchelfHook,
   onnxruntime,
+  openvino,
   coloredlogs,
   numpy,
   packaging,
@@ -58,6 +59,7 @@ buildPythonPackage {
       # dependency between the two. Option 2, because onnxruntime takes forever to build with cuda support.
       onnxruntime
     ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ openvino ]
     ++ lib.optionals onnxruntime.passthru.cudaSupport (
       with onnxruntime.passthru.cudaPackages;
       [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9263045ae0fa..f5dbd60d5f4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9797,6 +9797,7 @@ self: super: with self; {
       python3Packages = self;
       pythonSupport = true;
     };
+    inherit (pkgs) openvino;
   };
 
   onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
