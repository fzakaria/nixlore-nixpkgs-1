From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] cudaPackages.saxpy: avoid `lib.fileset`
Date: Wed, 01 Jan 2025 15:17:28 +0000
Message-ID: <369977.patch.800b3b593bb4@nixpkgs.nixlore.dev>
In-Reply-To: <369977@nixpkgs.nixlore.dev>
References: <369977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369977/commits/800b3b593bb49eaddef5396720ae7abb6bc80de5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a38901aa8539613589598f59f567b9001199badd)
---
 .../cuda-modules/saxpy/CMakeLists.txt         | 12 ----
 .../cuda-modules/saxpy/default.nix            |  9 +--
 pkgs/development/cuda-modules/saxpy/saxpy.cu  | 68 -------------------
 .../cuda-modules/saxpy/src/CMakeLists.txt     | 12 ++++
 .../cuda-modules/saxpy/src/saxpy.cu           | 68 +++++++++++++++++++
 5 files changed, 81 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/saxpy/CMakeLists.txt
 delete mode 100644 pkgs/development/cuda-modules/saxpy/saxpy.cu
 create mode 100644 pkgs/development/cuda-modules/saxpy/src/CMakeLists.txt
 create mode 100644 pkgs/development/cuda-modules/saxpy/src/saxpy.cu

diff --git a/pkgs/development/cuda-modules/saxpy/CMakeLists.txt b/pkgs/development/cuda-modules/saxpy/CMakeLists.txt
deleted file mode 100644
index a6954e6e8bee..000000000000
--- a/pkgs/development/cuda-modules/saxpy/CMakeLists.txt
+++ /dev/null
@@ -1,12 +0,0 @@
-cmake_minimum_required(VERSION 3.25)
-project(saxpy LANGUAGES CXX CUDA)
-
-find_package(CUDAToolkit REQUIRED COMPONENTS cudart cublas)
-
-add_executable(saxpy saxpy.cu)
-target_link_libraries(saxpy PUBLIC CUDA::cublas CUDA::cudart m)
-target_compile_features(saxpy PRIVATE cxx_std_14)
-target_compile_options(saxpy PRIVATE $<$<COMPILE_LANGUAGE:CUDA>:
-                                     --expt-relaxed-constexpr>)
-
-install(TARGETS saxpy)
diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
index 57b6120ccea9..c1d1711fc997 100644
--- a/pkgs/development/cuda-modules/saxpy/default.nix
+++ b/pkgs/development/cuda-modules/saxpy/default.nix
@@ -18,19 +18,12 @@ let
     libcublas
     ;
   inherit (lib) getDev getLib getOutput;
-  fs = lib.fileset;
 in
 backendStdenv.mkDerivation {
   pname = "saxpy";
   version = "unstable-2023-07-11";
 
-  src = fs.toSource {
-    root = ./.;
-    fileset = fs.unions [
-      ./CMakeLists.txt
-      ./saxpy.cu
-    ];
-  };
+  src = ./src;
 
   __structuredAttrs = true;
   strictDeps = true;
diff --git a/pkgs/development/cuda-modules/saxpy/saxpy.cu b/pkgs/development/cuda-modules/saxpy/saxpy.cu
deleted file mode 100644
index 912a6d1647b1..000000000000
--- a/pkgs/development/cuda-modules/saxpy/saxpy.cu
+++ /dev/null
@@ -1,68 +0,0 @@
-#include <cublas_v2.h>
-#include <cuda_runtime.h>
-#include <vector>
-
-#include <stdio.h>
-
-static inline void check(cudaError_t err, const char *context) {
-  if (err != cudaSuccess) {
-    fprintf(stderr, "CUDA error at %s: %s\n", context, cudaGetErrorString(err));
-    std::exit(EXIT_FAILURE);
-  }
-}
-
-#define CHECK(x) check(x, #x)
-
-__global__ void saxpy(int n, float a, float *x, float *y) {
-  int i = blockIdx.x * blockDim.x + threadIdx.x;
-  if (i < n)
-    y[i] = a * x[i] + y[i];
-}
-
-int main(void) {
-  setbuf(stderr, NULL);
-  fprintf(stderr, "Start\n");
-
-  int rtVersion, driverVersion;
-  CHECK(cudaRuntimeGetVersion(&rtVersion));
-  CHECK(cudaDriverGetVersion(&driverVersion));
-
-  fprintf(stderr, "Runtime version: %d\n", rtVersion);
-  fprintf(stderr, "Driver version: %d\n", driverVersion);
-
-  constexpr int N = 1 << 10;
-
-  std::vector<float> xHost(N), yHost(N);
-  for (int i = 0; i < N; i++) {
-    xHost[i] = 1.0f;
-    yHost[i] = 2.0f;
-  }
-
-  fprintf(stderr, "Host memory initialized, copying to the device\n");
-  fflush(stderr);
-
-  float *xDevice, *yDevice;
-  CHECK(cudaMalloc(&xDevice, N * sizeof(float)));
-  CHECK(cudaMalloc(&yDevice, N * sizeof(float)));
-
-  CHECK(cudaMemcpy(xDevice, xHost.data(), N * sizeof(float),
-                   cudaMemcpyHostToDevice));
-  CHECK(cudaMemcpy(yDevice, yHost.data(), N * sizeof(float),
-                   cudaMemcpyHostToDevice));
-  fprintf(stderr, "Scheduled a cudaMemcpy, calling the kernel\n");
-
-  saxpy<<<(N + 255) / 256, 256>>>(N, 2.0f, xDevice, yDevice);
-  fprintf(stderr, "Scheduled a kernel call\n");
-  CHECK(cudaGetLastError());
-
-  CHECK(cudaMemcpy(yHost.data(), yDevice, N * sizeof(float),
-                   cudaMemcpyDeviceToHost));
-
-  float maxError = 0.0f;
-  for (int i = 0; i < N; i++)
-    maxError = max(maxError, abs(yHost[i] - 4.0f));
-  fprintf(stderr, "Max error: %f\n", maxError);
-
-  CHECK(cudaFree(xDevice));
-  CHECK(cudaFree(yDevice));
-}
diff --git a/pkgs/development/cuda-modules/saxpy/src/CMakeLists.txt b/pkgs/development/cuda-modules/saxpy/src/CMakeLists.txt
new file mode 100644
index 000000000000..a6954e6e8bee
--- /dev/null
+++ b/pkgs/development/cuda-modules/saxpy/src/CMakeLists.txt
@@ -0,0 +1,12 @@
+cmake_minimum_required(VERSION 3.25)
+project(saxpy LANGUAGES CXX CUDA)
+
+find_package(CUDAToolkit REQUIRED COMPONENTS cudart cublas)
+
+add_executable(saxpy saxpy.cu)
+target_link_libraries(saxpy PUBLIC CUDA::cublas CUDA::cudart m)
+target_compile_features(saxpy PRIVATE cxx_std_14)
+target_compile_options(saxpy PRIVATE $<$<COMPILE_LANGUAGE:CUDA>:
+                                     --expt-relaxed-constexpr>)
+
+install(TARGETS saxpy)
diff --git a/pkgs/development/cuda-modules/saxpy/src/saxpy.cu b/pkgs/development/cuda-modules/saxpy/src/saxpy.cu
new file mode 100644
index 000000000000..912a6d1647b1
--- /dev/null
+++ b/pkgs/development/cuda-modules/saxpy/src/saxpy.cu
@@ -0,0 +1,68 @@
+#include <cublas_v2.h>
+#include <cuda_runtime.h>
+#include <vector>
+
+#include <stdio.h>
+
+static inline void check(cudaError_t err, const char *context) {
+  if (err != cudaSuccess) {
+    fprintf(stderr, "CUDA error at %s: %s\n", context, cudaGetErrorString(err));
+    std::exit(EXIT_FAILURE);
+  }
+}
+
+#define CHECK(x) check(x, #x)
+
+__global__ void saxpy(int n, float a, float *x, float *y) {
+  int i = blockIdx.x * blockDim.x + threadIdx.x;
+  if (i < n)
+    y[i] = a * x[i] + y[i];
+}
+
+int main(void) {
+  setbuf(stderr, NULL);
+  fprintf(stderr, "Start\n");
+
+  int rtVersion, driverVersion;
+  CHECK(cudaRuntimeGetVersion(&rtVersion));
+  CHECK(cudaDriverGetVersion(&driverVersion));
+
+  fprintf(stderr, "Runtime version: %d\n", rtVersion);
+  fprintf(stderr, "Driver version: %d\n", driverVersion);
+
+  constexpr int N = 1 << 10;
+
+  std::vector<float> xHost(N), yHost(N);
+  for (int i = 0; i < N; i++) {
+    xHost[i] = 1.0f;
+    yHost[i] = 2.0f;
+  }
+
+  fprintf(stderr, "Host memory initialized, copying to the device\n");
+  fflush(stderr);
+
+  float *xDevice, *yDevice;
+  CHECK(cudaMalloc(&xDevice, N * sizeof(float)));
+  CHECK(cudaMalloc(&yDevice, N * sizeof(float)));
+
+  CHECK(cudaMemcpy(xDevice, xHost.data(), N * sizeof(float),
+                   cudaMemcpyHostToDevice));
+  CHECK(cudaMemcpy(yDevice, yHost.data(), N * sizeof(float),
+                   cudaMemcpyHostToDevice));
+  fprintf(stderr, "Scheduled a cudaMemcpy, calling the kernel\n");
+
+  saxpy<<<(N + 255) / 256, 256>>>(N, 2.0f, xDevice, yDevice);
+  fprintf(stderr, "Scheduled a kernel call\n");
+  CHECK(cudaGetLastError());
+
+  CHECK(cudaMemcpy(yHost.data(), yDevice, N * sizeof(float),
+                   cudaMemcpyDeviceToHost));
+
+  float maxError = 0.0f;
+  for (int i = 0; i < N; i++)
+    maxError = max(maxError, abs(yHost[i] - 4.0f));
+  fprintf(stderr, "Max error: %f\n", maxError);
+
+  CHECK(cudaFree(xDevice));
+  CHECK(cudaFree(yDevice));
+}
