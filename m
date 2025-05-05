From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torch: refactor sources
Date: Mon, 05 May 2025 19:51:16 +0000
Message-ID: <404462.patch.a55491ada2ac@nixpkgs.nixlore.dev>
In-Reply-To: <404462@nixpkgs.nixlore.dev>
References: <404462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404462/commits/a55491ada2ace6d6e5499b4ccfaf4a12aede08b1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/bin.nix | 162 ----
 .../torch/bin/binary-hashes.nix               |  87 +++
 .../python-modules/torch/bin/default.nix      | 162 ++++
 .../python-modules/torch/bin/prefetch.sh      |  52 ++
 .../python-modules/torch/binary-hashes.nix    |  87 ---
 .../torch/clang19-template-warning.patch      |  31 -
 .../python-modules/torch/default.nix          | 734 ------------------
 .../torch/disable-cmake-mkl-rpath.patch       |  17 -
 .../torch/fix-cmake-cuda-toolkit.patch        |  15 -
 .../python-modules/torch/mk-runtime-check.nix |  20 -
 .../torch/mk-torch-compile-check.nix          |  38 -
 .../python-modules/torch/prefetch.sh          |  52 --
 .../torch/pytorch-pr-108847.patch             |  31 -
 .../source/clang19-template-warning.patch     |  31 +
 .../python-modules/torch/source/default.nix   | 734 ++++++++++++++++++
 .../source/disable-cmake-mkl-rpath.patch      |  17 +
 .../torch/source/fix-cmake-cuda-toolkit.patch |  15 +
 .../torch/source/pytorch-pr-108847.patch      |  31 +
 .../python-modules/torch/source/src.nix       | 690 ++++++++++++++++
 .../torch/source/xnnpack-bfloat16.patch       |  21 +
 pkgs/development/python-modules/torch/src.nix | 690 ----------------
 .../python-modules/torch/tests.nix            |  31 -
 .../python-modules/torch/tests/default.nix    |  31 +
 .../torch/tests/mk-runtime-check.nix          |  20 +
 .../torch/tests/mk-torch-compile-check.nix    |  38 +
 .../torch/xnnpack-bfloat16.patch              |  21 -
 pkgs/top-level/python-packages.nix            |   4 +-
 27 files changed, 1931 insertions(+), 1931 deletions(-)
 delete mode 100644 pkgs/development/python-modules/torch/bin.nix
 create mode 100644 pkgs/development/python-modules/torch/bin/binary-hashes.nix
 create mode 100644 pkgs/development/python-modules/torch/bin/default.nix
 create mode 100755 pkgs/development/python-modules/torch/bin/prefetch.sh
 delete mode 100644 pkgs/development/python-modules/torch/binary-hashes.nix
 delete mode 100644 pkgs/development/python-modules/torch/clang19-template-warning.patch
 delete mode 100644 pkgs/development/python-modules/torch/default.nix
 delete mode 100644 pkgs/development/python-modules/torch/disable-cmake-mkl-rpath.patch
 delete mode 100644 pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch
 delete mode 100644 pkgs/development/python-modules/torch/mk-runtime-check.nix
 delete mode 100644 pkgs/development/python-modules/torch/mk-torch-compile-check.nix
 delete mode 100755 pkgs/development/python-modules/torch/prefetch.sh
 delete mode 100644 pkgs/development/python-modules/torch/pytorch-pr-108847.patch
 create mode 100644 pkgs/development/python-modules/torch/source/clang19-template-warning.patch
 create mode 100644 pkgs/development/python-modules/torch/source/default.nix
 create mode 100644 pkgs/development/python-modules/torch/source/disable-cmake-mkl-rpath.patch
 create mode 100644 pkgs/development/python-modules/torch/source/fix-cmake-cuda-toolkit.patch
 create mode 100644 pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch
 create mode 100644 pkgs/development/python-modules/torch/source/src.nix
 create mode 100644 pkgs/development/python-modules/torch/source/xnnpack-bfloat16.patch
 delete mode 100644 pkgs/development/python-modules/torch/src.nix
 delete mode 100644 pkgs/development/python-modules/torch/tests.nix
 create mode 100644 pkgs/development/python-modules/torch/tests/default.nix
 create mode 100644 pkgs/development/python-modules/torch/tests/mk-runtime-check.nix
 create mode 100644 pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix
 delete mode 100644 pkgs/development/python-modules/torch/xnnpack-bfloat16.patch

diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
deleted file mode 100644
index 40ff32d88cb9..000000000000
--- a/pkgs/development/python-modules/torch/bin.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  lib,
-  stdenv,
-  python,
-  buildPythonPackage,
-  pythonOlder,
-  pythonAtLeast,
-  fetchurl,
-
-  # nativeBuildInputs
-  addDriverRunpath,
-  autoAddDriverRunpath,
-  autoPatchelfHook,
-
-  # buildInputs
-  cudaPackages,
-
-  # dependencies
-  filelock,
-  future,
-  jinja2,
-  networkx,
-  numpy,
-  pyyaml,
-  requests,
-  setuptools,
-  sympy,
-  typing-extensions,
-  triton,
-
-  callPackage,
-}:
-
-let
-  pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
-  srcs = import ./binary-hashes.nix version;
-  unsupported = throw "Unsupported system";
-  version = "2.7.0";
-in
-buildPythonPackage {
-  inherit version;
-
-  pname = "torch";
-  # Don't forget to update torch to the same version.
-
-  format = "wheel";
-
-  disabled = (pythonOlder "3.9") || (pythonAtLeast "3.14");
-
-  src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    addDriverRunpath
-    autoAddDriverRunpath
-    autoPatchelfHook
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
-    with cudaPackages;
-    [
-      # $out/${sitePackages}/nvfuser/_C*.so wants libnvToolsExt.so.1 but torch/lib only ships
-      # libnvToolsExt-$hash.so.1
-      cuda_nvtx
-
-      cuda_cudart
-      cuda_cupti
-      cuda_nvrtc
-      cudnn
-      cusparselt
-      libcublas
-      libcufft
-      libcufile
-      libcurand
-      libcusolver
-      libcusparse
-      nccl
-    ]
-  );
-
-  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
-    # This is the hardware-dependent userspace driver that comes from
-    # nvidia_x11 package. It must be deployed at runtime in
-    # /run/opengl-driver/lib or pointed at by LD_LIBRARY_PATH variable, rather
-    # than pinned in runpath
-    "libcuda.so.1"
-  ];
-
-  dependencies = [
-    filelock
-    future
-    jinja2
-    networkx
-    numpy
-    pyyaml
-    requests
-    setuptools
-    sympy
-    typing-extensions
-  ] ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [ triton ];
-
-  postInstall = ''
-    # ONNX conversion
-    rm -rf $out/bin
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
-  '';
-
-  # See https://github.com/NixOS/nixpkgs/issues/296179
-  #
-  # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
-  # it when it is needed at runtime.
-  extraRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
-    "${lib.getLib cudaPackages.cuda_nvrtc}/lib"
-  ];
-  postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "postPatchelfPhase" ];
-  postPatchelfPhase = ''
-    while IFS= read -r -d $'\0' elf ; do
-      for extra in $extraRunpaths ; do
-        echo patchelf "$elf" --add-rpath "$extra" >&2
-        patchelf "$elf" --add-rpath "$extra"
-      done
-    done < <(
-      find "''${!outputLib}" "$out" -type f -iname '*.so' -print0
-    )
-  '';
-
-  # The wheel-binary is not stripped to avoid the error of `ImportError: libtorch_cuda_cpp.so: ELF load command address/offset not properly aligned.`.
-  dontStrip = true;
-
-  pythonImportsCheck = [ "torch" ];
-
-  passthru.tests = callPackage ./tests.nix { };
-
-  meta = {
-    description = "PyTorch: Tensors and Dynamic neural networks in Python with strong GPU acceleration";
-    homepage = "https://pytorch.org/";
-    changelog = "https://github.com/pytorch/pytorch/releases/tag/v${version}";
-    # Includes CUDA and Intel MKL, but redistributions of the binary are not limited.
-    # https://docs.nvidia.com/cuda/eula/index.html
-    # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
-    # torch's license is BSD3.
-    # torch-bin used to vendor CUDA. It still links against CUDA and MKL.
-    license = with lib.licenses; [
-      bsd3
-      issl
-      unfreeRedistributable
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-    hydraPlatforms = [ ]; # output size 3.2G on 1.11.0
-    maintainers = with lib.maintainers; [
-      GaetanLepage
-      junjihashimoto
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/torch/bin/binary-hashes.nix b/pkgs/development/python-modules/torch/bin/binary-hashes.nix
new file mode 100644
index 000000000000..a94a39aae52a
--- /dev/null
+++ b/pkgs/development/python-modules/torch/bin/binary-hashes.nix
@@ -0,0 +1,87 @@
+# Warning: use the same CUDA version as torch-bin.
+#
+# Precompiled wheels can be found at:
+# https://download.pytorch.org/whl/torch_stable.html
+
+# To add a new version, run "prefetch.sh 'new-version'" to paste the generated file as follows.
+
+version:
+builtins.getAttr version {
+  "2.7.0" = {
+    x86_64-linux-39 = {
+      name = "torch-2.7.0-cp39-cp39-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp39-cp39-manylinux_2_28_x86_64.whl";
+      hash = "sha256-9Eb5eyDLBwdHsQP7ZA35QbiMtoyNOwFTgofQXVan6HQ=";
+    };
+    x86_64-linux-310 = {
+      name = "torch-2.7.0-cp310-cp310-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp310-cp310-manylinux_2_28_x86_64.whl";
+      hash = "sha256-rBhJVT7mc9+vtExhDGDLYKKJDw4Rf0NZmlJs93fri4w=";
+    };
+    x86_64-linux-311 = {
+      name = "torch-2.7.0-cp311-cp311-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp311-cp311-manylinux_2_28_x86_64.whl";
+      hash = "sha256-xLvAtL5gMZuhzvyQvpVXsxfws8Jh7s65bKbgND7sVr8=";
+    };
+    x86_64-linux-312 = {
+      name = "torch-2.7.0-cp312-cp312-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp312-cp312-manylinux_2_28_x86_64.whl";
+      hash = "sha256-fA8I0cRKAqutOJNz3d/OdZBLlppBC+L05RCUg909wM4=";
+    };
+    x86_64-linux-313 = {
+      name = "torch-2.7.0-cp313-cp313-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp313-cp313-manylinux_2_28_x86_64.whl";
+      hash = "sha256-0vafkJ2l3FIRPsZqhR1iB589UsgxhM9kvuvfEsovcFw=";
+    };
+    aarch64-darwin-39 = {
+      name = "torch-2.7.0-cp39-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp39-none-macosx_11_0_arm64.whl";
+      hash = "sha256-zNdQkUFxOZeGG3qUfvCnFxQ81+kkCt3RaPOLqP0j/VY=";
+    };
+    aarch64-darwin-310 = {
+      name = "torch-2.7.0-cp310-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp310-none-macosx_11_0_arm64.whl";
+      hash = "sha256-NOAWjtbemRIWEtciJOWbKlioPa5kmZmQ6tpyYMXdWC0=";
+    };
+    aarch64-darwin-311 = {
+      name = "torch-2.7.0-cp311-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp311-none-macosx_11_0_arm64.whl";
+      hash = "sha256-Co1DyqNCuZhhAexf61u/HYZXC1yqAenLQmN4MRJY/d4=";
+    };
+    aarch64-darwin-312 = {
+      name = "torch-2.7.0-cp312-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp312-none-macosx_11_0_arm64.whl";
+      hash = "sha256-MLdoiocjmn3oPyaTM2Udjlgq//zm9ZH/8IwEb3eHKW4=";
+    };
+    aarch64-darwin-313 = {
+      name = "torch-2.7.0-cp313-none-macosx_11_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp313-none-macosx_11_0_arm64.whl";
+      hash = "sha256-J/UAe99F97t69/EdGCjVwkh+AwaQr7PYmmUf1wNqOQ4=";
+    };
+    aarch64-linux-39 = {
+      name = "torch-2.7.0-cp39-cp39-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp39-cp39-manylinux_2_28_aarch64.whl";
+      hash = "sha256-fQpBBrwP4zkpX1CZAM5GIo9Fua2GRmYv5Qx9nllgw8E=";
+    };
+    aarch64-linux-310 = {
+      name = "torch-2.7.0-cp310-cp310-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
+      hash = "sha256-I4aFne5hkaJXHOFcZcPhgAjU5vF9UlbUm0Zg5UZNyug=";
+    };
+    aarch64-linux-311 = {
+      name = "torch-2.7.0-cp311-cp311-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      hash = "sha256-zlEDde15Ij2z7BRP4Uy8/8ijYaxX85Z0OX/y2Ns7LCE=";
+    };
+    aarch64-linux-312 = {
+      name = "torch-2.7.0-cp312-cp312-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      hash = "sha256-qEW2872jxA9zaEfe3pXYv+yB+34RRYzSWXO6E1Qs8fY=";
+    };
+    aarch64-linux-313 = {
+      name = "torch-2.7.0-cp313-cp313-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      hash = "sha256-rd+RB5OVIv+ztg0pAP7oOKd9vgmOJkPgEWT0b4YS+cA=";
+    };
+  };
+}
diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
new file mode 100644
index 000000000000..268bd4ddca21
--- /dev/null
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  stdenv,
+  python,
+  buildPythonPackage,
+  pythonOlder,
+  pythonAtLeast,
+  fetchurl,
+
+  # nativeBuildInputs
+  addDriverRunpath,
+  autoAddDriverRunpath,
+  autoPatchelfHook,
+
+  # buildInputs
+  cudaPackages,
+
+  # dependencies
+  filelock,
+  future,
+  jinja2,
+  networkx,
+  numpy,
+  pyyaml,
+  requests,
+  setuptools,
+  sympy,
+  typing-extensions,
+  triton,
+
+  callPackage,
+}:
+
+let
+  pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
+  srcs = import ./binary-hashes.nix version;
+  unsupported = throw "Unsupported system";
+  version = "2.7.0";
+in
+buildPythonPackage {
+  inherit version;
+
+  pname = "torch";
+  # Don't forget to update torch to the same version.
+
+  format = "wheel";
+
+  disabled = (pythonOlder "3.9") || (pythonAtLeast "3.14");
+
+  src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    addDriverRunpath
+    autoAddDriverRunpath
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
+    with cudaPackages;
+    [
+      # $out/${sitePackages}/nvfuser/_C*.so wants libnvToolsExt.so.1 but torch/lib only ships
+      # libnvToolsExt-$hash.so.1
+      cuda_nvtx
+
+      cuda_cudart
+      cuda_cupti
+      cuda_nvrtc
+      cudnn
+      cusparselt
+      libcublas
+      libcufft
+      libcufile
+      libcurand
+      libcusolver
+      libcusparse
+      nccl
+    ]
+  );
+
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
+    # This is the hardware-dependent userspace driver that comes from
+    # nvidia_x11 package. It must be deployed at runtime in
+    # /run/opengl-driver/lib or pointed at by LD_LIBRARY_PATH variable, rather
+    # than pinned in runpath
+    "libcuda.so.1"
+  ];
+
+  dependencies = [
+    filelock
+    future
+    jinja2
+    networkx
+    numpy
+    pyyaml
+    requests
+    setuptools
+    sympy
+    typing-extensions
+  ] ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [ triton ];
+
+  postInstall = ''
+    # ONNX conversion
+    rm -rf $out/bin
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
+  '';
+
+  # See https://github.com/NixOS/nixpkgs/issues/296179
+  #
+  # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
+  # it when it is needed at runtime.
+  extraRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
+    "${lib.getLib cudaPackages.cuda_nvrtc}/lib"
+  ];
+  postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "postPatchelfPhase" ];
+  postPatchelfPhase = ''
+    while IFS= read -r -d $'\0' elf ; do
+      for extra in $extraRunpaths ; do
+        echo patchelf "$elf" --add-rpath "$extra" >&2
+        patchelf "$elf" --add-rpath "$extra"
+      done
+    done < <(
+      find "''${!outputLib}" "$out" -type f -iname '*.so' -print0
+    )
+  '';
+
+  # The wheel-binary is not stripped to avoid the error of `ImportError: libtorch_cuda_cpp.so: ELF load command address/offset not properly aligned.`.
+  dontStrip = true;
+
+  pythonImportsCheck = [ "torch" ];
+
+  passthru.tests = callPackage ../tests { };
+
+  meta = {
+    description = "PyTorch: Tensors and Dynamic neural networks in Python with strong GPU acceleration";
+    homepage = "https://pytorch.org/";
+    changelog = "https://github.com/pytorch/pytorch/releases/tag/v${version}";
+    # Includes CUDA and Intel MKL, but redistributions of the binary are not limited.
+    # https://docs.nvidia.com/cuda/eula/index.html
+    # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
+    # torch's license is BSD3.
+    # torch-bin used to vendor CUDA. It still links against CUDA and MKL.
+    license = with lib.licenses; [
+      bsd3
+      issl
+      unfreeRedistributable
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    hydraPlatforms = [ ]; # output size 3.2G on 1.11.0
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      junjihashimoto
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/torch/bin/prefetch.sh b/pkgs/development/python-modules/torch/bin/prefetch.sh
new file mode 100755
index 000000000000..169d5f802ab0
--- /dev/null
+++ b/pkgs/development/python-modules/torch/bin/prefetch.sh
@@ -0,0 +1,52 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-prefetch-scripts
+
+set -eou pipefail
+
+version=$1
+
+linux_cuda_version="cu128"
+linux_cuda_bucket="https://download.pytorch.org/whl/${linux_cuda_version}"
+linux_cpu_bucket="https://download.pytorch.org/whl/cpu"
+darwin_bucket="https://download.pytorch.org/whl/cpu"
+
+url_and_key_list=(
+    "x86_64-linux-39 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp39-cp39-manylinux_2_28_x86_64.whl torch-${version}-cp39-cp39-linux_x86_64.whl"
+    "x86_64-linux-310 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp310-cp310-manylinux_2_28_x86_64.whl torch-${version}-cp310-cp310-linux_x86_64.whl"
+    "x86_64-linux-311 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp311-cp311-manylinux_2_28_x86_64.whl torch-${version}-cp311-cp311-linux_x86_64.whl"
+    "x86_64-linux-312 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp312-cp312-manylinux_2_28_x86_64.whl torch-${version}-cp312-cp312-linux_x86_64.whl"
+    "x86_64-linux-313 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp313-cp313-manylinux_2_28_x86_64.whl torch-${version}-cp313-cp313-linux_x86_64.whl"
+    "aarch64-darwin-39 $darwin_bucket/torch-${version}-cp39-none-macosx_11_0_arm64.whl torch-${version}-cp39-none-macosx_11_0_arm64.whl"
+    "aarch64-darwin-310 $darwin_bucket/torch-${version}-cp310-none-macosx_11_0_arm64.whl torch-${version}-cp310-none-macosx_11_0_arm64.whl"
+    "aarch64-darwin-311 $darwin_bucket/torch-${version}-cp311-none-macosx_11_0_arm64.whl torch-${version}-cp311-none-macosx_11_0_arm64.whl"
+    "aarch64-darwin-312 $darwin_bucket/torch-${version}-cp312-none-macosx_11_0_arm64.whl torch-${version}-cp312-none-macosx_11_0_arm64.whl"
+    "aarch64-darwin-313 $darwin_bucket/torch-${version}-cp313-none-macosx_11_0_arm64.whl torch-${version}-cp313-none-macosx_11_0_arm64.whl"
+    "aarch64-linux-39 $linux_cpu_bucket/torch-${version}%2Bcpu-cp39-cp39-manylinux_2_28_aarch64.whl torch-${version}-cp39-cp39-manylinux_2_28_aarch64.whl"
+    "aarch64-linux-310 $linux_cpu_bucket/torch-${version}%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl torch-${version}-cp310-cp310-manylinux_2_28_aarch64.whl"
+    "aarch64-linux-311 $linux_cpu_bucket/torch-${version}%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl torch-${version}-cp311-cp311-manylinux_2_28_aarch64.whl"
+    "aarch64-linux-312 $linux_cpu_bucket/torch-${version}%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl torch-${version}-cp312-cp312-manylinux_2_28_aarch64.whl"
+    "aarch64-linux-313 $linux_cpu_bucket/torch-${version}%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl torch-${version}-cp313-cp313-manylinux_2_28_aarch64.whl"
+)
+
+hashfile="binary-hashes-$version.nix"
+echo "  \"$version\" = {" >>$hashfile
+
+for url_and_key in "${url_and_key_list[@]}"; do
+    key=$(echo "$url_and_key" | cut -d' ' -f1)
+    url=$(echo "$url_and_key" | cut -d' ' -f2)
+    name=$(echo "$url_and_key" | cut -d' ' -f3)
+
+    echo "prefetching ${url}..."
+    hash=$(nix hash convert --hash-algo sha256 $(nix-prefetch-url "$url" --name "$name"))
+
+    echo "    $key = {" >>$hashfile
+    echo "      name = \"$name\";" >>$hashfile
+    echo "      url = \"$url\";" >>$hashfile
+    echo "      hash = \"$hash\";" >>$hashfile
+    echo "    };" >>$hashfile
+
+    echo
+done
+
+echo "  };" >>$hashfile
+echo "done."
diff --git a/pkgs/development/python-modules/torch/binary-hashes.nix b/pkgs/development/python-modules/torch/binary-hashes.nix
deleted file mode 100644
index a94a39aae52a..000000000000
--- a/pkgs/development/python-modules/torch/binary-hashes.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-# Warning: use the same CUDA version as torch-bin.
-#
-# Precompiled wheels can be found at:
-# https://download.pytorch.org/whl/torch_stable.html
-
-# To add a new version, run "prefetch.sh 'new-version'" to paste the generated file as follows.
-
-version:
-builtins.getAttr version {
-  "2.7.0" = {
-    x86_64-linux-39 = {
-      name = "torch-2.7.0-cp39-cp39-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp39-cp39-manylinux_2_28_x86_64.whl";
-      hash = "sha256-9Eb5eyDLBwdHsQP7ZA35QbiMtoyNOwFTgofQXVan6HQ=";
-    };
-    x86_64-linux-310 = {
-      name = "torch-2.7.0-cp310-cp310-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp310-cp310-manylinux_2_28_x86_64.whl";
-      hash = "sha256-rBhJVT7mc9+vtExhDGDLYKKJDw4Rf0NZmlJs93fri4w=";
-    };
-    x86_64-linux-311 = {
-      name = "torch-2.7.0-cp311-cp311-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp311-cp311-manylinux_2_28_x86_64.whl";
-      hash = "sha256-xLvAtL5gMZuhzvyQvpVXsxfws8Jh7s65bKbgND7sVr8=";
-    };
-    x86_64-linux-312 = {
-      name = "torch-2.7.0-cp312-cp312-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp312-cp312-manylinux_2_28_x86_64.whl";
-      hash = "sha256-fA8I0cRKAqutOJNz3d/OdZBLlppBC+L05RCUg909wM4=";
-    };
-    x86_64-linux-313 = {
-      name = "torch-2.7.0-cp313-cp313-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu128/torch-2.7.0%2Bcu128-cp313-cp313-manylinux_2_28_x86_64.whl";
-      hash = "sha256-0vafkJ2l3FIRPsZqhR1iB589UsgxhM9kvuvfEsovcFw=";
-    };
-    aarch64-darwin-39 = {
-      name = "torch-2.7.0-cp39-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp39-none-macosx_11_0_arm64.whl";
-      hash = "sha256-zNdQkUFxOZeGG3qUfvCnFxQ81+kkCt3RaPOLqP0j/VY=";
-    };
-    aarch64-darwin-310 = {
-      name = "torch-2.7.0-cp310-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp310-none-macosx_11_0_arm64.whl";
-      hash = "sha256-NOAWjtbemRIWEtciJOWbKlioPa5kmZmQ6tpyYMXdWC0=";
-    };
-    aarch64-darwin-311 = {
-      name = "torch-2.7.0-cp311-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp311-none-macosx_11_0_arm64.whl";
-      hash = "sha256-Co1DyqNCuZhhAexf61u/HYZXC1yqAenLQmN4MRJY/d4=";
-    };
-    aarch64-darwin-312 = {
-      name = "torch-2.7.0-cp312-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp312-none-macosx_11_0_arm64.whl";
-      hash = "sha256-MLdoiocjmn3oPyaTM2Udjlgq//zm9ZH/8IwEb3eHKW4=";
-    };
-    aarch64-darwin-313 = {
-      name = "torch-2.7.0-cp313-none-macosx_11_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0-cp313-none-macosx_11_0_arm64.whl";
-      hash = "sha256-J/UAe99F97t69/EdGCjVwkh+AwaQr7PYmmUf1wNqOQ4=";
-    };
-    aarch64-linux-39 = {
-      name = "torch-2.7.0-cp39-cp39-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp39-cp39-manylinux_2_28_aarch64.whl";
-      hash = "sha256-fQpBBrwP4zkpX1CZAM5GIo9Fua2GRmYv5Qx9nllgw8E=";
-    };
-    aarch64-linux-310 = {
-      name = "torch-2.7.0-cp310-cp310-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      hash = "sha256-I4aFne5hkaJXHOFcZcPhgAjU5vF9UlbUm0Zg5UZNyug=";
-    };
-    aarch64-linux-311 = {
-      name = "torch-2.7.0-cp311-cp311-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      hash = "sha256-zlEDde15Ij2z7BRP4Uy8/8ijYaxX85Z0OX/y2Ns7LCE=";
-    };
-    aarch64-linux-312 = {
-      name = "torch-2.7.0-cp312-cp312-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      hash = "sha256-qEW2872jxA9zaEfe3pXYv+yB+34RRYzSWXO6E1Qs8fY=";
-    };
-    aarch64-linux-313 = {
-      name = "torch-2.7.0-cp313-cp313-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.7.0%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      hash = "sha256-rd+RB5OVIv+ztg0pAP7oOKd9vgmOJkPgEWT0b4YS+cA=";
-    };
-  };
-}
diff --git a/pkgs/development/python-modules/torch/clang19-template-warning.patch b/pkgs/development/python-modules/torch/clang19-template-warning.patch
deleted file mode 100644
index deec511d011b..000000000000
--- a/pkgs/development/python-modules/torch/clang19-template-warning.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-Submodule third_party/libnop contains modified content
-diff --git a/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h b/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h
-index cffbde1..b6ebfab 100644
---- a/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h
-+++ b/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h
-@@ -238,7 +238,7 @@ class Variant {
-   // resulting type.
-   template <typename... Args>
-   void Construct(Args&&... args) {
--    index_ = value_.template Construct(std::forward<Args>(args)...);
-+    index_ = value_.template Construct<>(std::forward<Args>(args)...);
-   }
-   void Construct(EmptyVariant) {}
- 
-@@ -255,14 +255,14 @@ class Variant {
-   // multiple element types.
-   template <typename T, typename U>
-   void Assign(TypeTag<T>, U&& value) {
--    if (!value_.template Assign(TypeTag<T>{}, index_, std::forward<U>(value))) {
-+    if (!value_.template Assign<>(TypeTag<T>{}, index_, std::forward<U>(value))) {
-       Destruct();
-       Construct(TypeTag<T>{}, std::forward<U>(value));
-     }
-   }
-   template <typename T>
-   void Assign(T&& value) {
--    if (!value_.template Assign(index_, std::forward<T>(value))) {
-+    if (!value_.template Assign<>(index_, std::forward<T>(value))) {
-       Destruct();
-       Construct(std::forward<T>(value));
-     }
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
deleted file mode 100644
index 35500312a9e7..000000000000
--- a/pkgs/development/python-modules/torch/default.nix
+++ /dev/null
@@ -1,734 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchFromGitLab,
-  git-unroll,
-  buildPythonPackage,
-  python,
-  runCommand,
-  writeShellScript,
-  config,
-  cudaSupport ? config.cudaSupport,
-  cudaPackages,
-  autoAddDriverRunpath,
-  effectiveMagma ?
-    if cudaSupport then
-      magma-cuda-static
-    else if rocmSupport then
-      magma-hip
-    else
-      magma,
-  magma,
-  magma-hip,
-  magma-cuda-static,
-  # Use the system NCCL as long as we're targeting CUDA on a supported platform.
-  useSystemNccl ? (cudaSupport && !cudaPackages.nccl.meta.unsupported || rocmSupport),
-  MPISupport ? false,
-  mpi,
-  buildDocs ? false,
-
-  # tests.cudaAvailable:
-  callPackage,
-
-  # Native build inputs
-  cmake,
-  symlinkJoin,
-  which,
-  pybind11,
-  pkg-config,
-  removeReferencesTo,
-
-  # Build inputs
-  apple-sdk_13,
-  numactl,
-
-  # dependencies
-  astunparse,
-  expecttest,
-  filelock,
-  fsspec,
-  hypothesis,
-  jinja2,
-  networkx,
-  packaging,
-  psutil,
-  pyyaml,
-  requests,
-  sympy,
-  types-dataclasses,
-  typing-extensions,
-  # ROCm build and `torch.compile` requires `triton`
-  tritonSupport ? (!stdenv.hostPlatform.isDarwin),
-  triton,
-
-  # TODO: 1. callPackage needs to learn to distinguish between the task
-  #          of "asking for an attribute from the parent scope" and
-  #          the task of "exposing a formal parameter in .override".
-  # TODO: 2. We should probably abandon attributes such as `torchWithCuda` (etc.)
-  #          as they routinely end up consuming the wrong arguments\
-  #          (dependencies without cuda support).
-  #          Instead we should rely on overlays and nixpkgsFun.
-  # (@SomeoneSerge)
-  _tritonEffective ?
-    if cudaSupport then
-      triton-cuda
-    else if rocmSupport then
-      rocmPackages.triton
-    else
-      triton,
-  triton-cuda,
-
-  # Disable MKLDNN on aarch64-darwin, it negatively impacts performance,
-  # this is also what official pytorch build does
-  mklDnnSupport ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
-
-  # virtual pkg that consistently instantiates blas across nixpkgs
-  # See https://github.com/NixOS/nixpkgs/pull/83888
-  blas,
-
-  # ninja (https://ninja-build.org) must be available to run C++ extensions tests,
-  ninja,
-
-  # dependencies for torch.utils.tensorboard
-  pillow,
-  six,
-  tensorboard,
-  protobuf,
-
-  # ROCm dependencies
-  rocmSupport ? config.rocmSupport,
-  rocmPackages,
-  gpuTargets ? [ ],
-
-  vulkanSupport ? false,
-  vulkan-headers,
-  vulkan-loader,
-  shaderc,
-}:
-
-let
-  inherit (lib)
-    attrsets
-    lists
-    strings
-    trivial
-    ;
-  inherit (cudaPackages) cudaFlags cudnn nccl;
-
-  triton = throw "python3Packages.torch: use _tritonEffective instead of triton to avoid divergence";
-
-  setBool = v: if v then "1" else "0";
-
-  # https://github.com/pytorch/pytorch/blob/v2.6.0/torch/utils/cpp_extension.py#L2046-L2048
-  supportedTorchCudaCapabilities =
-    let
-      real = [
-        "3.5"
-        "3.7"
-        "5.0"
-        "5.2"
-        "5.3"
-        "6.0"
-        "6.1"
-        "6.2"
-        "7.0"
-        "7.2"
-        "7.5"
-        "8.0"
-        "8.6"
-        "8.7"
-        "8.9"
-        "9.0"
-        "9.0a"
-        "10.0"
-      ];
-      ptx = lists.map (x: "${x}+PTX") real;
-    in
-    real ++ ptx;
-
-  # NOTE: The lists.subtractLists function is perhaps a bit unintuitive. It subtracts the elements
-  #   of the first list *from* the second list. That means:
-  #   lists.subtractLists a b = b - a
-
-  # For CUDA
-  supportedCudaCapabilities = lists.intersectLists cudaFlags.cudaCapabilities supportedTorchCudaCapabilities;
-  unsupportedCudaCapabilities = lists.subtractLists supportedCudaCapabilities cudaFlags.cudaCapabilities;
-
-  isCudaJetson = cudaSupport && cudaPackages.cudaFlags.isJetsonBuild;
-
-  # Use trivial.warnIf to print a warning if any unsupported GPU targets are specified.
-  gpuArchWarner =
-    supported: unsupported:
-    trivial.throwIf (supported == [ ]) (
-      "No supported GPU targets specified. Requested GPU targets: "
-      + strings.concatStringsSep ", " unsupported
-    ) supported;
-
-  # Create the gpuTargetString.
-  gpuTargetString = strings.concatStringsSep ";" (
-    if gpuTargets != [ ] then
-      # If gpuTargets is specified, it always takes priority.
-      gpuTargets
-    else if cudaSupport then
-      gpuArchWarner supportedCudaCapabilities unsupportedCudaCapabilities
-    else if rocmSupport then
-      rocmPackages.clr.gpuTargets
-    else
-      throw "No GPU targets specified"
-  );
-
-  rocmtoolkit_joined = symlinkJoin {
-    name = "rocm-merged";
-
-    paths = with rocmPackages; [
-      rocm-core
-      clr
-      rccl
-      miopen
-      aotriton
-      rocrand
-      rocblas
-      rocsparse
-      hipsparse
-      rocthrust
-      rocprim
-      hipcub
-      roctracer
-      rocfft
-      rocsolver
-      hipfft
-      hiprand
-      hipsolver
-      hipblas-common
-      hipblas
-      hipblaslt
-      rocminfo
-      rocm-comgr
-      rocm-device-libs
-      rocm-runtime
-      clr.icd
-      hipify
-    ];
-
-    # Fix `setuptools` not being found
-    postBuild = ''
-      rm -rf $out/nix-support
-    '';
-  };
-
-  brokenConditions = attrsets.filterAttrs (_: cond: cond) {
-    "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
-    "CUDA is not targeting Linux" = cudaSupport && !stdenv.hostPlatform.isLinux;
-    "Unsupported CUDA version" =
-      cudaSupport
-      && !(builtins.elem cudaPackages.cudaMajorVersion [
-        "11"
-        "12"
-      ]);
-    "MPI cudatoolkit does not match cudaPackages.cudatoolkit" =
-      MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
-    # This used to be a deep package set comparison between cudaPackages and
-    # effectiveMagma.cudaPackages, making torch too strict in cudaPackages.
-    # In particular, this triggered warnings from cuda's `aliases.nix`
-    "Magma cudaPackages does not match cudaPackages" =
-      cudaSupport && (effectiveMagma.cudaPackages.cudaVersion != cudaPackages.cudaVersion);
-  };
-
-  unroll-src = writeShellScript "unroll-src" ''
-    echo "{
-      version,
-      fetchFromGitLab,
-      fetchFromGitHub,
-      runCommand,
-    }:
-    assert version == "'"'$1'"'";"
-    ${lib.getExe git-unroll} https://github.com/pytorch/pytorch v$1
-    echo
-    echo "# Update using: unroll-src [version]"
-  '';
-
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
-in
-buildPythonPackage rec {
-  pname = "torch";
-  # Don't forget to update torch-bin to the same version.
-  version = "2.6.0";
-  pyproject = true;
-
-  stdenv = stdenv';
-
-  outputs = [
-    "out" # output standard python package
-    "dev" # output libtorch headers
-    "lib" # output libtorch libraries
-    "cxxdev" # propagated deps for the cmake consumers of torch
-  ];
-  cudaPropagateToOutput = "cxxdev";
-
-  src = callPackage ./src.nix {
-    inherit
-      version
-      fetchFromGitHub
-      fetchFromGitLab
-      runCommand
-      ;
-  };
-
-  patches =
-    [
-      ./clang19-template-warning.patch
-      # fix invalid static cast in XNNPACK
-      # https://github.com/google/XNNPACK/issues/7489
-      ./xnnpack-bfloat16.patch
-    ]
-    ++ lib.optionals cudaSupport [ ./fix-cmake-cuda-toolkit.patch ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      # Propagate CUPTI to Kineto by overriding the search path with environment variables.
-      # https://github.com/pytorch/pytorch/pull/108847
-      ./pytorch-pr-108847.patch
-    ]
-    ++ lib.optionals (lib.getName blas.provider == "mkl") [
-      # The CMake install tries to add some hardcoded rpaths, incompatible
-      # with the Nix store, which fails. Simply remove this step to get
-      # rpaths that point to the Nix store.
-      ./disable-cmake-mkl-rpath.patch
-    ];
-
-  postPatch =
-    ''
-      substituteInPlace cmake/public/cuda.cmake \
-        --replace-fail \
-          'message(FATAL_ERROR "Found two conflicting CUDA' \
-          'message(WARNING "Found two conflicting CUDA' \
-        --replace-warn \
-          "set(CUDAToolkit_ROOT" \
-          "# Upstream: set(CUDAToolkit_ROOT"
-      substituteInPlace third_party/gloo/cmake/Cuda.cmake \
-        --replace-warn "find_package(CUDAToolkit 7.0" "find_package(CUDAToolkit"
-
-      # annotations (3.7), print_function (3.0), with_statement (2.6) are all supported
-      sed -i -e "/from __future__ import/d" **.py
-      substituteInPlace third_party/NNPACK/CMakeLists.txt \
-        --replace-fail "PYTHONPATH=" 'PYTHONPATH=$ENV{PYTHONPATH}:'
-      # flag from cmakeFlags doesn't work, not clear why
-      # setting it at the top of NNPACK's own CMakeLists does
-      sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
-    ''
-    + lib.optionalString rocmSupport ''
-      # https://github.com/facebookincubator/gloo/pull/297
-      substituteInPlace third_party/gloo/cmake/Hipify.cmake \
-        --replace-fail "\''${HIPIFY_COMMAND}" "python \''${HIPIFY_COMMAND}"
-
-      # Replace hard-coded rocm paths
-      substituteInPlace caffe2/CMakeLists.txt \
-        --replace-fail "/opt/rocm" "${rocmtoolkit_joined}" \
-        --replace-fail "hcc/include" "hip/include" \
-        --replace-fail "rocblas/include" "include/rocblas" \
-        --replace-fail "hipsparse/include" "include/hipsparse"
-
-      # Doesn't pick up the environment variable?
-      substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
-        --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}" \
-        --replace-fail "/opt/rocm" "${rocmtoolkit_joined}"
-
-      # Strangely, this is never set in cmake
-      substituteInPlace cmake/public/LoadHIP.cmake \
-        --replace "set(ROCM_PATH \$ENV{ROCM_PATH})" \
-          "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})"
-    ''
-    # Detection of NCCL version doesn't work particularly well when using the static binary.
-    + lib.optionalString cudaSupport ''
-      substituteInPlace cmake/Modules/FindNCCL.cmake \
-        --replace-fail \
-          'message(FATAL_ERROR "Found NCCL header version and library version' \
-          'message(WARNING "Found NCCL header version and library version'
-    ''
-    # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
-    # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
-    # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
-    # until https://github.com/pytorch/pytorch/issues/76082 is addressed
-    + lib.optionalString cudaSupport ''
-      rm cmake/Modules/FindCUDAToolkit.cmake
-    '';
-
-  # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
-  # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
-  # without extreme care to ensure they don't lock each other out of shared resources.
-  # For more, see https://github.com/open-mpi/ompi/issues/7733#issuecomment-629806195.
-  preConfigure =
-    lib.optionalString cudaSupport ''
-      export TORCH_CUDA_ARCH_LIST="${gpuTargetString}"
-      export CUPTI_INCLUDE_DIR=${lib.getDev cudaPackages.cuda_cupti}/include
-      export CUPTI_LIBRARY_DIR=${lib.getLib cudaPackages.cuda_cupti}/lib
-    ''
-    + lib.optionalString (cudaSupport && cudaPackages ? cudnn) ''
-      export CUDNN_INCLUDE_DIR=${lib.getLib cudnn}/include
-      export CUDNN_LIB_DIR=${cudnn.lib}/lib
-    ''
-    + lib.optionalString rocmSupport ''
-      export ROCM_PATH=${rocmtoolkit_joined}
-      export ROCM_SOURCE_DIR=${rocmtoolkit_joined}
-      export PYTORCH_ROCM_ARCH="${gpuTargetString}"
-      export CMAKE_CXX_FLAGS="-I${rocmtoolkit_joined}/include -I${rocmtoolkit_joined}/include/rocblas"
-      python tools/amd_build/build_amd.py
-    '';
-
-  # Use pytorch's custom configurations
-  dontUseCmakeConfigure = true;
-
-  # causes possible redefinition of _FORTIFY_SOURCE
-  hardeningDisable = [ "fortify3" ];
-
-  BUILD_NAMEDTENSOR = setBool true;
-  BUILD_DOCS = setBool buildDocs;
-
-  # We only do an imports check, so do not build tests either.
-  BUILD_TEST = setBool false;
-
-  # ninja hook doesn't automatically turn on ninja
-  # because pytorch setup.py is responsible for this
-  CMAKE_GENERATOR = "Ninja";
-
-  # Unlike MKL, oneDNN (née MKLDNN) is FOSS, so we enable support for
-  # it by default. PyTorch currently uses its own vendored version
-  # of oneDNN through Intel iDeep.
-  USE_MKLDNN = setBool mklDnnSupport;
-  USE_MKLDNN_CBLAS = setBool mklDnnSupport;
-
-  # Avoid using pybind11 from git submodule
-  # Also avoids pytorch exporting the headers of pybind11
-  USE_SYSTEM_PYBIND11 = true;
-
-  # Multicore CPU convnet support
-  USE_NNPACK = 1;
-
-  # Explicitly enable MPS for Darwin
-  USE_MPS = setBool stdenv.hostPlatform.isDarwin;
-
-  # building torch.distributed on Darwin is disabled by default
-  # https://pytorch.org/docs/stable/distributed.html#torch.distributed.is_available
-  USE_DISTRIBUTED = setBool true;
-
-  cmakeFlags =
-    [
-      (lib.cmakeFeature "PYTHON_SIX_SOURCE_DIR" "${six.src}")
-      # (lib.cmakeBool "CMAKE_FIND_DEBUG_MODE" true)
-      (lib.cmakeFeature "CUDAToolkit_VERSION" cudaPackages.cudaVersion)
-    ]
-    ++ lib.optionals cudaSupport [
-      # Unbreaks version discovery in enable_language(CUDA) when wrapping nvcc with ccache
-      # Cf. https://gitlab.kitware.com/cmake/cmake/-/issues/26363
-      (lib.cmakeFeature "CMAKE_CUDA_COMPILER_TOOLKIT_VERSION" cudaPackages.cudaVersion)
-    ];
-
-  preBuild = ''
-    export MAX_JOBS=$NIX_BUILD_CORES
-    ${python.pythonOnBuildForHost.interpreter} setup.py build --cmake-only
-    ${cmake}/bin/cmake build
-  '';
-
-  preFixup = ''
-    function join_by { local IFS="$1"; shift; echo "$*"; }
-    function strip2 {
-      IFS=':'
-      read -ra RP <<< $(patchelf --print-rpath $1)
-      IFS=' '
-      RP_NEW=$(join_by : ''${RP[@]:2})
-      patchelf --set-rpath \$ORIGIN:''${RP_NEW} "$1"
-    }
-    for f in $(find ''${out} -name 'libcaffe2*.so')
-    do
-      strip2 $f
-    done
-  '';
-
-  # Override the (weirdly) wrong version set by default. See
-  # https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-449718038
-  # https://github.com/pytorch/pytorch/blob/v1.0.0/setup.py#L267
-  PYTORCH_BUILD_VERSION = version;
-  PYTORCH_BUILD_NUMBER = 0;
-
-  # In-tree builds of NCCL are not supported.
-  # Use NCCL when cudaSupport is enabled and nccl is available.
-  USE_NCCL = setBool useSystemNccl;
-  USE_SYSTEM_NCCL = USE_NCCL;
-  USE_STATIC_NCCL = USE_NCCL;
-
-  # Set the correct Python library path, broken since
-  # https://github.com/pytorch/pytorch/commit/3d617333e
-  PYTHON_LIB_REL_PATH = "${placeholder "out"}/${python.sitePackages}";
-
-  env =
-    {
-      # disable warnings as errors as they break the build on every compiler
-      # bump, among other things.
-      # Also of interest: pytorch ignores CXXFLAGS uses CFLAGS for both C and C++:
-      # https://github.com/pytorch/pytorch/blob/v1.11.0/setup.py#L17
-      NIX_CFLAGS_COMPILE = toString (
-        [
-          "-Wno-error"
-        ]
-        # fix build aarch64-linux build failure with GCC14
-        ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-          "-Wno-error=incompatible-pointer-types"
-        ]
-      );
-      USE_VULKAN = setBool vulkanSupport;
-    }
-    // lib.optionalAttrs vulkanSupport {
-      VULKAN_SDK = shaderc.bin;
-    }
-    // lib.optionalAttrs rocmSupport {
-      AOTRITON_INSTALLED_PREFIX = "${rocmPackages.aotriton}";
-    };
-
-  nativeBuildInputs =
-    [
-      cmake
-      which
-      ninja
-      pybind11
-      pkg-config
-      removeReferencesTo
-    ]
-    ++ lib.optionals cudaSupport (
-      with cudaPackages;
-      [
-        autoAddDriverRunpath
-        cuda_nvcc
-      ]
-    )
-    ++ lib.optionals isCudaJetson [ cudaPackages.autoAddCudaCompatRunpath ]
-    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
-
-  buildInputs =
-    [
-      blas
-      blas.provider
-    ]
-    ++ lib.optionals cudaSupport (
-      with cudaPackages;
-      [
-        cuda_cccl # <thrust/*>
-        cuda_cudart # cuda_runtime.h and libraries
-        cuda_cupti # For kineto
-        cuda_nvcc # crt/host_config.h; even though we include this in nativeBuildInputs, it's needed here too
-        cuda_nvml_dev # <nvml.h>
-        cuda_nvrtc
-        cuda_nvtx # -llibNVToolsExt
-        cusparselt
-        libcublas
-        libcufft
-        libcurand
-        libcusolver
-        libcusparse
-      ]
-      ++ lists.optionals (cudaPackages ? cudnn) [ cudnn ]
-      ++ lists.optionals useSystemNccl [
-        # Some platforms do not support NCCL (i.e., Jetson)
-        nccl # Provides nccl.h AND a static copy of NCCL!
-      ]
-      ++ lists.optionals (strings.versionOlder cudaVersion "11.8") [
-        cuda_nvprof # <cuda_profiler_api.h>
-      ]
-      ++ lists.optionals (strings.versionAtLeast cudaVersion "11.8") [
-        cuda_profiler_api # <cuda_profiler_api.h>
-      ]
-    )
-    ++ lib.optionals rocmSupport [ rocmPackages.llvm.openmp ]
-    ++ lib.optionals (cudaSupport || rocmSupport) [ effectiveMagma ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ numactl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_13
-    ]
-    ++ lib.optionals tritonSupport [ _tritonEffective ]
-    ++ lib.optionals MPISupport [ mpi ]
-    ++ lib.optionals rocmSupport [
-      rocmtoolkit_joined
-      rocmPackages.clr # Added separately so setup hook applies
-    ];
-
-  pythonRelaxDeps = [
-    "sympy"
-  ];
-  dependencies =
-    [
-      astunparse
-      expecttest
-      filelock
-      fsspec
-      hypothesis
-      jinja2
-      networkx
-      ninja
-      packaging
-      psutil
-      pyyaml
-      requests
-      sympy
-      types-dataclasses
-      typing-extensions
-
-      # the following are required for tensorboard support
-      pillow
-      six
-      tensorboard
-      protobuf
-
-      # torch/csrc requires `pybind11` at runtime
-      pybind11
-    ]
-    ++ lib.optionals tritonSupport [ _tritonEffective ]
-    ++ lib.optionals vulkanSupport [
-      vulkan-headers
-      vulkan-loader
-    ];
-
-  propagatedCxxBuildInputs =
-    [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
-
-  # Tests take a long time and may be flaky, so just sanity-check imports
-  doCheck = false;
-
-  pythonImportsCheck = [ "torch" ];
-
-  nativeCheckInputs = [
-    hypothesis
-    ninja
-    psutil
-  ];
-
-  checkPhase =
-    with lib.versions;
-    with lib.strings;
-    concatStringsSep " " [
-      "runHook preCheck"
-      "${python.interpreter} test/run_test.py"
-      "--exclude"
-      (concatStringsSep " " [
-        "utils" # utils requires git, which is not allowed in the check phase
-
-        # "dataloader" # psutils correctly finds and triggers multiprocessing, but is too sandboxed to run -- resulting in numerous errors
-        # ^^^^^^^^^^^^ NOTE: while test_dataloader does return errors, these are acceptable errors and do not interfere with the build
-
-        # tensorboard has acceptable failures for pytorch 1.3.x due to dependencies on tensorboard-plugins
-        (optionalString (majorMinor version == "1.3") "tensorboard")
-      ])
-      "runHook postCheck"
-    ];
-
-  pythonRemoveDeps = [
-    # In our dist-info the name is just "triton"
-    "pytorch-triton-rocm"
-  ];
-
-  postInstall =
-    ''
-      find "$out/${python.sitePackages}/torch/include" "$out/${python.sitePackages}/torch/lib" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
-
-      mkdir $dev
-
-      # CppExtension requires that include files are packaged with the main
-      # python library output; which is why they are copied here.
-      cp -r $out/${python.sitePackages}/torch/include $dev/include
-
-      # Cmake files under /share are different and can be safely moved. This
-      # avoids unnecessary closure blow-up due to apple sdk references when
-      # USE_DISTRIBUTED is enabled.
-      mv $out/${python.sitePackages}/torch/share $dev/share
-
-      # Fix up library paths for split outputs
-      substituteInPlace \
-        $dev/share/cmake/Torch/TorchConfig.cmake \
-        --replace-fail \''${TORCH_INSTALL_PREFIX}/lib "$lib/lib"
-
-      substituteInPlace \
-        $dev/share/cmake/Caffe2/Caffe2Targets-release.cmake \
-        --replace-fail \''${_IMPORT_PREFIX}/lib "$lib/lib"
-
-      mkdir $lib
-      mv $out/${python.sitePackages}/torch/lib $lib/lib
-      ln -s $lib/lib $out/${python.sitePackages}/torch/lib
-    ''
-    + lib.optionalString rocmSupport ''
-      substituteInPlace $dev/share/cmake/Tensorpipe/TensorpipeTargets-release.cmake \
-        --replace-fail "\''${_IMPORT_PREFIX}/lib64" "$lib/lib"
-
-      substituteInPlace $dev/share/cmake/ATen/ATenConfig.cmake \
-        --replace-fail "/build/source/torch/include" "$dev/include"
-    '';
-
-  postFixup =
-    ''
-      mkdir -p "$cxxdev/nix-support"
-      printWords "''${propagatedCxxBuildInputs[@]}" >> "$cxxdev/nix-support/propagated-build-inputs"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      for f in $(ls $lib/lib/*.dylib); do
-          install_name_tool -id $lib/lib/$(basename $f) $f || true
-      done
-
-      install_name_tool -change @rpath/libshm.dylib $lib/lib/libshm.dylib $lib/lib/libtorch_python.dylib
-      install_name_tool -change @rpath/libtorch.dylib $lib/lib/libtorch.dylib $lib/lib/libtorch_python.dylib
-      install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libtorch_python.dylib
-
-      install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libtorch.dylib
-
-      install_name_tool -change @rpath/libtorch.dylib $lib/lib/libtorch.dylib $lib/lib/libshm.dylib
-      install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libshm.dylib
-    '';
-
-  # See https://github.com/NixOS/nixpkgs/issues/296179
-  #
-  # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
-  # it when it is needed at runtime.
-  extraRunpaths = lib.optionals cudaSupport [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];
-  postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "postPatchelfPhase" ];
-  postPatchelfPhase = ''
-    while IFS= read -r -d $'\0' elf ; do
-      for extra in $extraRunpaths ; do
-        echo patchelf "$elf" --add-rpath "$extra" >&2
-        patchelf "$elf" --add-rpath "$extra"
-      done
-    done < <(
-      find "''${!outputLib}" "$out" -type f -iname '*.so' -print0
-    )
-  '';
-
-  # Builds in 2+h with 2 cores, and ~15m with a big-parallel builder.
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  passthru = {
-    inherit
-      cudaSupport
-      cudaPackages
-      rocmSupport
-      rocmPackages
-      unroll-src
-      ;
-    cudaCapabilities = if cudaSupport then supportedCudaCapabilities else [ ];
-    # At least for 1.10.2 `torch.fft` is unavailable unless BLAS provider is MKL. This attribute allows for easy detection of its availability.
-    blasProvider = blas.provider;
-    # To help debug when a package is broken due to CUDA support
-    inherit brokenConditions;
-    tests = callPackage ./tests.nix { };
-  };
-
-  meta = {
-    changelog = "https://github.com/pytorch/pytorch/releases/tag/v${version}";
-    # keep PyTorch in the description so the package can be found under that name on search.nixos.org
-    description = "PyTorch: Tensors and Dynamic neural networks in Python with strong GPU acceleration";
-    homepage = "https://pytorch.org/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      teh
-      thoughtpolice
-      tscholak
-    ]; # tscholak esp. for darwin-related builds
-    platforms =
-      lib.platforms.linux
-      ++ lib.optionals (!cudaSupport && !rocmSupport) lib.platforms.darwin;
-    broken = builtins.any trivial.id (builtins.attrValues brokenConditions);
-  };
-}
diff --git a/pkgs/development/python-modules/torch/disable-cmake-mkl-rpath.patch b/pkgs/development/python-modules/torch/disable-cmake-mkl-rpath.patch
deleted file mode 100644
index bbb1bc2e5b9f..000000000000
--- a/pkgs/development/python-modules/torch/disable-cmake-mkl-rpath.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/cmake/public/mkl.cmake b/cmake/public/mkl.cmake
-index 2f6d1fd905..f30464be07 100644
---- a/cmake/public/mkl.cmake
-+++ b/cmake/public/mkl.cmake
-@@ -16,12 +16,6 @@ foreach(MKL_LIB IN LISTS MKL_LIBRARIES)
-   endif()
- endforeach()
- 
--# TODO: This is a hack, it will not pick up architecture dependent
--# MKL libraries correctly; see https://github.com/pytorch/pytorch/issues/73008
--set_property(
--  TARGET caffe2::mkl PROPERTY INTERFACE_LINK_DIRECTORIES
--  ${MKL_ROOT}/lib ${MKL_ROOT}/lib/intel64 ${MKL_ROOT}/lib/intel64_win ${MKL_ROOT}/lib/win-x64)
--
- if(UNIX)
-   if(USE_STATIC_MKL)
-     foreach(MKL_LIB_PATH IN LISTS MKL_LIBRARIES)
diff --git a/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch b/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch
deleted file mode 100644
index 9767d8fee308..000000000000
--- a/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index c4cd4b2c2a..e983b21353 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1319,10 +1319,6 @@ if(BUILD_SHARED_LIBS)
-     DIRECTORY ${PROJECT_SOURCE_DIR}/cmake/Modules_CUDA_fix
-     DESTINATION share/cmake/Caffe2/
-     COMPONENT dev)
--  install(
--    FILES ${PROJECT_SOURCE_DIR}/cmake/Modules/FindCUDAToolkit.cmake
--    DESTINATION share/cmake/Caffe2/
--    COMPONENT dev)
-   install(
-     FILES ${PROJECT_SOURCE_DIR}/cmake/Modules/FindCUSPARSELT.cmake
-     DESTINATION share/cmake/Caffe2/
diff --git a/pkgs/development/python-modules/torch/mk-runtime-check.nix b/pkgs/development/python-modules/torch/mk-runtime-check.nix
deleted file mode 100644
index 61180a19aaba..000000000000
--- a/pkgs/development/python-modules/torch/mk-runtime-check.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  cudaPackages,
-  feature,
-  libraries,
-  versionAttr,
-  pythonPackages,
-}:
-
-(cudaPackages.writeGpuTestPython.override { python3Packages = pythonPackages; })
-  {
-    inherit feature;
-    inherit libraries;
-    name = "${feature}Available";
-  }
-  ''
-    import torch
-    message = f"{torch.cuda.is_available()=} and {torch.version.${versionAttr}=}"
-    assert torch.cuda.is_available() and torch.version.${versionAttr}, message
-    print(message)
-  ''
diff --git a/pkgs/development/python-modules/torch/mk-torch-compile-check.nix b/pkgs/development/python-modules/torch/mk-torch-compile-check.nix
deleted file mode 100644
index 268ed5297da9..000000000000
--- a/pkgs/development/python-modules/torch/mk-torch-compile-check.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  cudaPackages,
-  feature ? null,
-  lib,
-  libraries,
-  name ? if feature == null then "torch-compile-cpu" else "torch-compile-${feature}",
-  pythonPackages,
-  stdenv,
-}:
-let
-  deviceStr = if feature == null then "" else '', device="cuda"'';
-in
-(cudaPackages.writeGpuTestPython.override { python3Packages = pythonPackages; })
-  {
-    inherit name feature libraries;
-    makeWrapperArgs = [
-      "--suffix"
-      "PATH"
-      ":"
-      "${lib.getBin stdenv.cc}/bin"
-    ];
-  }
-  ''
-    import torch
-
-
-    @torch.compile
-    def opt_foo2(x, y):
-        a = torch.sin(x)
-        b = torch.cos(y)
-        return a + b
-
-
-    print(
-      opt_foo2(
-        torch.randn(10, 10${deviceStr}),
-        torch.randn(10, 10${deviceStr})))
-  ''
diff --git a/pkgs/development/python-modules/torch/prefetch.sh b/pkgs/development/python-modules/torch/prefetch.sh
deleted file mode 100755
index 169d5f802ab0..000000000000
--- a/pkgs/development/python-modules/torch/prefetch.sh
+++ /dev/null
@@ -1,52 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-prefetch-scripts
-
-set -eou pipefail
-
-version=$1
-
-linux_cuda_version="cu128"
-linux_cuda_bucket="https://download.pytorch.org/whl/${linux_cuda_version}"
-linux_cpu_bucket="https://download.pytorch.org/whl/cpu"
-darwin_bucket="https://download.pytorch.org/whl/cpu"
-
-url_and_key_list=(
-    "x86_64-linux-39 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp39-cp39-manylinux_2_28_x86_64.whl torch-${version}-cp39-cp39-linux_x86_64.whl"
-    "x86_64-linux-310 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp310-cp310-manylinux_2_28_x86_64.whl torch-${version}-cp310-cp310-linux_x86_64.whl"
-    "x86_64-linux-311 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp311-cp311-manylinux_2_28_x86_64.whl torch-${version}-cp311-cp311-linux_x86_64.whl"
-    "x86_64-linux-312 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp312-cp312-manylinux_2_28_x86_64.whl torch-${version}-cp312-cp312-linux_x86_64.whl"
-    "x86_64-linux-313 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp313-cp313-manylinux_2_28_x86_64.whl torch-${version}-cp313-cp313-linux_x86_64.whl"
-    "aarch64-darwin-39 $darwin_bucket/torch-${version}-cp39-none-macosx_11_0_arm64.whl torch-${version}-cp39-none-macosx_11_0_arm64.whl"
-    "aarch64-darwin-310 $darwin_bucket/torch-${version}-cp310-none-macosx_11_0_arm64.whl torch-${version}-cp310-none-macosx_11_0_arm64.whl"
-    "aarch64-darwin-311 $darwin_bucket/torch-${version}-cp311-none-macosx_11_0_arm64.whl torch-${version}-cp311-none-macosx_11_0_arm64.whl"
-    "aarch64-darwin-312 $darwin_bucket/torch-${version}-cp312-none-macosx_11_0_arm64.whl torch-${version}-cp312-none-macosx_11_0_arm64.whl"
-    "aarch64-darwin-313 $darwin_bucket/torch-${version}-cp313-none-macosx_11_0_arm64.whl torch-${version}-cp313-none-macosx_11_0_arm64.whl"
-    "aarch64-linux-39 $linux_cpu_bucket/torch-${version}%2Bcpu-cp39-cp39-manylinux_2_28_aarch64.whl torch-${version}-cp39-cp39-manylinux_2_28_aarch64.whl"
-    "aarch64-linux-310 $linux_cpu_bucket/torch-${version}%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl torch-${version}-cp310-cp310-manylinux_2_28_aarch64.whl"
-    "aarch64-linux-311 $linux_cpu_bucket/torch-${version}%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl torch-${version}-cp311-cp311-manylinux_2_28_aarch64.whl"
-    "aarch64-linux-312 $linux_cpu_bucket/torch-${version}%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl torch-${version}-cp312-cp312-manylinux_2_28_aarch64.whl"
-    "aarch64-linux-313 $linux_cpu_bucket/torch-${version}%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl torch-${version}-cp313-cp313-manylinux_2_28_aarch64.whl"
-)
-
-hashfile="binary-hashes-$version.nix"
-echo "  \"$version\" = {" >>$hashfile
-
-for url_and_key in "${url_and_key_list[@]}"; do
-    key=$(echo "$url_and_key" | cut -d' ' -f1)
-    url=$(echo "$url_and_key" | cut -d' ' -f2)
-    name=$(echo "$url_and_key" | cut -d' ' -f3)
-
-    echo "prefetching ${url}..."
-    hash=$(nix hash convert --hash-algo sha256 $(nix-prefetch-url "$url" --name "$name"))
-
-    echo "    $key = {" >>$hashfile
-    echo "      name = \"$name\";" >>$hashfile
-    echo "      url = \"$url\";" >>$hashfile
-    echo "      hash = \"$hash\";" >>$hashfile
-    echo "    };" >>$hashfile
-
-    echo
-done
-
-echo "  };" >>$hashfile
-echo "done."
diff --git a/pkgs/development/python-modules/torch/pytorch-pr-108847.patch b/pkgs/development/python-modules/torch/pytorch-pr-108847.patch
deleted file mode 100644
index 9511191ca926..000000000000
--- a/pkgs/development/python-modules/torch/pytorch-pr-108847.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From bf4050edab9f294a8e0060c47f906cd7a80f25a2 Mon Sep 17 00:00:00 2001
-From: Samuel Ainsworth <skainsworth@gmail.com>
-Date: Sat, 9 Sep 2023 02:04:09 +0000
-Subject: [PATCH] Dependencies.cmake: support building against CUPTI outside of
- CUDA_SOURCE_DIR
-
-Limitation discovered in https://github.com/NixOS/nixpkgs/pull/249259.
----
- cmake/Dependencies.cmake | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/cmake/Dependencies.cmake b/cmake/Dependencies.cmake
-index 0602d534dc4c14..5f6a5f79f3e3dc 100644
---- a/cmake/Dependencies.cmake
-+++ b/cmake/Dependencies.cmake
-@@ -1879,6 +1879,7 @@ if(USE_KINETO)
-         ${CUDA_SOURCE_DIR}/extras/CUPTI/lib64
-         ${CUDA_SOURCE_DIR}/lib
-         ${CUDA_SOURCE_DIR}/lib64
-+        $ENV{CUPTI_LIBRARY_DIR}
-         NO_DEFAULT_PATH)
- 
-     find_path(CUPTI_INCLUDE_DIR cupti.h PATHS
-@@ -1886,6 +1887,7 @@ if(USE_KINETO)
-         ${CUDA_INCLUDE_DIRS}
-         ${CUDA_SOURCE_DIR}
-         ${CUDA_SOURCE_DIR}/include
-+        $ENV{CUPTI_INCLUDE_DIR}
-         NO_DEFAULT_PATH)
- 
-     if(CUPTI_LIBRARY_PATH AND CUPTI_INCLUDE_DIR)
diff --git a/pkgs/development/python-modules/torch/source/clang19-template-warning.patch b/pkgs/development/python-modules/torch/source/clang19-template-warning.patch
new file mode 100644
index 000000000000..deec511d011b
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/clang19-template-warning.patch
@@ -0,0 +1,31 @@
+Submodule third_party/libnop contains modified content
+diff --git a/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h b/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h
+index cffbde1..b6ebfab 100644
+--- a/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h
++++ b/third_party/tensorpipe/third_party/libnop/include/nop/types/variant.h
+@@ -238,7 +238,7 @@ class Variant {
+   // resulting type.
+   template <typename... Args>
+   void Construct(Args&&... args) {
+-    index_ = value_.template Construct(std::forward<Args>(args)...);
++    index_ = value_.template Construct<>(std::forward<Args>(args)...);
+   }
+   void Construct(EmptyVariant) {}
+ 
+@@ -255,14 +255,14 @@ class Variant {
+   // multiple element types.
+   template <typename T, typename U>
+   void Assign(TypeTag<T>, U&& value) {
+-    if (!value_.template Assign(TypeTag<T>{}, index_, std::forward<U>(value))) {
++    if (!value_.template Assign<>(TypeTag<T>{}, index_, std::forward<U>(value))) {
+       Destruct();
+       Construct(TypeTag<T>{}, std::forward<U>(value));
+     }
+   }
+   template <typename T>
+   void Assign(T&& value) {
+-    if (!value_.template Assign(index_, std::forward<T>(value))) {
++    if (!value_.template Assign<>(index_, std::forward<T>(value))) {
+       Destruct();
+       Construct(std::forward<T>(value));
+     }
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
new file mode 100644
index 000000000000..3fd0e9d11ee7
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -0,0 +1,734 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchFromGitLab,
+  git-unroll,
+  buildPythonPackage,
+  python,
+  runCommand,
+  writeShellScript,
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+  autoAddDriverRunpath,
+  effectiveMagma ?
+    if cudaSupport then
+      magma-cuda-static
+    else if rocmSupport then
+      magma-hip
+    else
+      magma,
+  magma,
+  magma-hip,
+  magma-cuda-static,
+  # Use the system NCCL as long as we're targeting CUDA on a supported platform.
+  useSystemNccl ? (cudaSupport && !cudaPackages.nccl.meta.unsupported || rocmSupport),
+  MPISupport ? false,
+  mpi,
+  buildDocs ? false,
+
+  # tests.cudaAvailable:
+  callPackage,
+
+  # Native build inputs
+  cmake,
+  symlinkJoin,
+  which,
+  pybind11,
+  pkg-config,
+  removeReferencesTo,
+
+  # Build inputs
+  apple-sdk_13,
+  numactl,
+
+  # dependencies
+  astunparse,
+  expecttest,
+  filelock,
+  fsspec,
+  hypothesis,
+  jinja2,
+  networkx,
+  packaging,
+  psutil,
+  pyyaml,
+  requests,
+  sympy,
+  types-dataclasses,
+  typing-extensions,
+  # ROCm build and `torch.compile` requires `triton`
+  tritonSupport ? (!stdenv.hostPlatform.isDarwin),
+  triton,
+
+  # TODO: 1. callPackage needs to learn to distinguish between the task
+  #          of "asking for an attribute from the parent scope" and
+  #          the task of "exposing a formal parameter in .override".
+  # TODO: 2. We should probably abandon attributes such as `torchWithCuda` (etc.)
+  #          as they routinely end up consuming the wrong arguments\
+  #          (dependencies without cuda support).
+  #          Instead we should rely on overlays and nixpkgsFun.
+  # (@SomeoneSerge)
+  _tritonEffective ?
+    if cudaSupport then
+      triton-cuda
+    else if rocmSupport then
+      rocmPackages.triton
+    else
+      triton,
+  triton-cuda,
+
+  # Disable MKLDNN on aarch64-darwin, it negatively impacts performance,
+  # this is also what official pytorch build does
+  mklDnnSupport ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
+
+  # virtual pkg that consistently instantiates blas across nixpkgs
+  # See https://github.com/NixOS/nixpkgs/pull/83888
+  blas,
+
+  # ninja (https://ninja-build.org) must be available to run C++ extensions tests,
+  ninja,
+
+  # dependencies for torch.utils.tensorboard
+  pillow,
+  six,
+  tensorboard,
+  protobuf,
+
+  # ROCm dependencies
+  rocmSupport ? config.rocmSupport,
+  rocmPackages,
+  gpuTargets ? [ ],
+
+  vulkanSupport ? false,
+  vulkan-headers,
+  vulkan-loader,
+  shaderc,
+}:
+
+let
+  inherit (lib)
+    attrsets
+    lists
+    strings
+    trivial
+    ;
+  inherit (cudaPackages) cudaFlags cudnn nccl;
+
+  triton = throw "python3Packages.torch: use _tritonEffective instead of triton to avoid divergence";
+
+  setBool = v: if v then "1" else "0";
+
+  # https://github.com/pytorch/pytorch/blob/v2.6.0/torch/utils/cpp_extension.py#L2046-L2048
+  supportedTorchCudaCapabilities =
+    let
+      real = [
+        "3.5"
+        "3.7"
+        "5.0"
+        "5.2"
+        "5.3"
+        "6.0"
+        "6.1"
+        "6.2"
+        "7.0"
+        "7.2"
+        "7.5"
+        "8.0"
+        "8.6"
+        "8.7"
+        "8.9"
+        "9.0"
+        "9.0a"
+        "10.0"
+      ];
+      ptx = lists.map (x: "${x}+PTX") real;
+    in
+    real ++ ptx;
+
+  # NOTE: The lists.subtractLists function is perhaps a bit unintuitive. It subtracts the elements
+  #   of the first list *from* the second list. That means:
+  #   lists.subtractLists a b = b - a
+
+  # For CUDA
+  supportedCudaCapabilities = lists.intersectLists cudaFlags.cudaCapabilities supportedTorchCudaCapabilities;
+  unsupportedCudaCapabilities = lists.subtractLists supportedCudaCapabilities cudaFlags.cudaCapabilities;
+
+  isCudaJetson = cudaSupport && cudaPackages.cudaFlags.isJetsonBuild;
+
+  # Use trivial.warnIf to print a warning if any unsupported GPU targets are specified.
+  gpuArchWarner =
+    supported: unsupported:
+    trivial.throwIf (supported == [ ]) (
+      "No supported GPU targets specified. Requested GPU targets: "
+      + strings.concatStringsSep ", " unsupported
+    ) supported;
+
+  # Create the gpuTargetString.
+  gpuTargetString = strings.concatStringsSep ";" (
+    if gpuTargets != [ ] then
+      # If gpuTargets is specified, it always takes priority.
+      gpuTargets
+    else if cudaSupport then
+      gpuArchWarner supportedCudaCapabilities unsupportedCudaCapabilities
+    else if rocmSupport then
+      rocmPackages.clr.gpuTargets
+    else
+      throw "No GPU targets specified"
+  );
+
+  rocmtoolkit_joined = symlinkJoin {
+    name = "rocm-merged";
+
+    paths = with rocmPackages; [
+      rocm-core
+      clr
+      rccl
+      miopen
+      aotriton
+      rocrand
+      rocblas
+      rocsparse
+      hipsparse
+      rocthrust
+      rocprim
+      hipcub
+      roctracer
+      rocfft
+      rocsolver
+      hipfft
+      hiprand
+      hipsolver
+      hipblas-common
+      hipblas
+      hipblaslt
+      rocminfo
+      rocm-comgr
+      rocm-device-libs
+      rocm-runtime
+      clr.icd
+      hipify
+    ];
+
+    # Fix `setuptools` not being found
+    postBuild = ''
+      rm -rf $out/nix-support
+    '';
+  };
+
+  brokenConditions = attrsets.filterAttrs (_: cond: cond) {
+    "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
+    "CUDA is not targeting Linux" = cudaSupport && !stdenv.hostPlatform.isLinux;
+    "Unsupported CUDA version" =
+      cudaSupport
+      && !(builtins.elem cudaPackages.cudaMajorVersion [
+        "11"
+        "12"
+      ]);
+    "MPI cudatoolkit does not match cudaPackages.cudatoolkit" =
+      MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
+    # This used to be a deep package set comparison between cudaPackages and
+    # effectiveMagma.cudaPackages, making torch too strict in cudaPackages.
+    # In particular, this triggered warnings from cuda's `aliases.nix`
+    "Magma cudaPackages does not match cudaPackages" =
+      cudaSupport && (effectiveMagma.cudaPackages.cudaVersion != cudaPackages.cudaVersion);
+  };
+
+  unroll-src = writeShellScript "unroll-src" ''
+    echo "{
+      version,
+      fetchFromGitLab,
+      fetchFromGitHub,
+      runCommand,
+    }:
+    assert version == "'"'$1'"'";"
+    ${lib.getExe git-unroll} https://github.com/pytorch/pytorch v$1
+    echo
+    echo "# Update using: unroll-src [version]"
+  '';
+
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+buildPythonPackage rec {
+  pname = "torch";
+  # Don't forget to update torch-bin to the same version.
+  version = "2.6.0";
+  pyproject = true;
+
+  stdenv = stdenv';
+
+  outputs = [
+    "out" # output standard python package
+    "dev" # output libtorch headers
+    "lib" # output libtorch libraries
+    "cxxdev" # propagated deps for the cmake consumers of torch
+  ];
+  cudaPropagateToOutput = "cxxdev";
+
+  src = callPackage ./src.nix {
+    inherit
+      version
+      fetchFromGitHub
+      fetchFromGitLab
+      runCommand
+      ;
+  };
+
+  patches =
+    [
+      ./clang19-template-warning.patch
+      # fix invalid static cast in XNNPACK
+      # https://github.com/google/XNNPACK/issues/7489
+      ./xnnpack-bfloat16.patch
+    ]
+    ++ lib.optionals cudaSupport [ ./fix-cmake-cuda-toolkit.patch ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # Propagate CUPTI to Kineto by overriding the search path with environment variables.
+      # https://github.com/pytorch/pytorch/pull/108847
+      ./pytorch-pr-108847.patch
+    ]
+    ++ lib.optionals (lib.getName blas.provider == "mkl") [
+      # The CMake install tries to add some hardcoded rpaths, incompatible
+      # with the Nix store, which fails. Simply remove this step to get
+      # rpaths that point to the Nix store.
+      ./disable-cmake-mkl-rpath.patch
+    ];
+
+  postPatch =
+    ''
+      substituteInPlace cmake/public/cuda.cmake \
+        --replace-fail \
+          'message(FATAL_ERROR "Found two conflicting CUDA' \
+          'message(WARNING "Found two conflicting CUDA' \
+        --replace-warn \
+          "set(CUDAToolkit_ROOT" \
+          "# Upstream: set(CUDAToolkit_ROOT"
+      substituteInPlace third_party/gloo/cmake/Cuda.cmake \
+        --replace-warn "find_package(CUDAToolkit 7.0" "find_package(CUDAToolkit"
+
+      # annotations (3.7), print_function (3.0), with_statement (2.6) are all supported
+      sed -i -e "/from __future__ import/d" **.py
+      substituteInPlace third_party/NNPACK/CMakeLists.txt \
+        --replace-fail "PYTHONPATH=" 'PYTHONPATH=$ENV{PYTHONPATH}:'
+      # flag from cmakeFlags doesn't work, not clear why
+      # setting it at the top of NNPACK's own CMakeLists does
+      sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
+    ''
+    + lib.optionalString rocmSupport ''
+      # https://github.com/facebookincubator/gloo/pull/297
+      substituteInPlace third_party/gloo/cmake/Hipify.cmake \
+        --replace-fail "\''${HIPIFY_COMMAND}" "python \''${HIPIFY_COMMAND}"
+
+      # Replace hard-coded rocm paths
+      substituteInPlace caffe2/CMakeLists.txt \
+        --replace-fail "/opt/rocm" "${rocmtoolkit_joined}" \
+        --replace-fail "hcc/include" "hip/include" \
+        --replace-fail "rocblas/include" "include/rocblas" \
+        --replace-fail "hipsparse/include" "include/hipsparse"
+
+      # Doesn't pick up the environment variable?
+      substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
+        --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}" \
+        --replace-fail "/opt/rocm" "${rocmtoolkit_joined}"
+
+      # Strangely, this is never set in cmake
+      substituteInPlace cmake/public/LoadHIP.cmake \
+        --replace "set(ROCM_PATH \$ENV{ROCM_PATH})" \
+          "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})"
+    ''
+    # Detection of NCCL version doesn't work particularly well when using the static binary.
+    + lib.optionalString cudaSupport ''
+      substituteInPlace cmake/Modules/FindNCCL.cmake \
+        --replace-fail \
+          'message(FATAL_ERROR "Found NCCL header version and library version' \
+          'message(WARNING "Found NCCL header version and library version'
+    ''
+    # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
+    # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
+    # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
+    # until https://github.com/pytorch/pytorch/issues/76082 is addressed
+    + lib.optionalString cudaSupport ''
+      rm cmake/Modules/FindCUDAToolkit.cmake
+    '';
+
+  # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
+  # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
+  # without extreme care to ensure they don't lock each other out of shared resources.
+  # For more, see https://github.com/open-mpi/ompi/issues/7733#issuecomment-629806195.
+  preConfigure =
+    lib.optionalString cudaSupport ''
+      export TORCH_CUDA_ARCH_LIST="${gpuTargetString}"
+      export CUPTI_INCLUDE_DIR=${lib.getDev cudaPackages.cuda_cupti}/include
+      export CUPTI_LIBRARY_DIR=${lib.getLib cudaPackages.cuda_cupti}/lib
+    ''
+    + lib.optionalString (cudaSupport && cudaPackages ? cudnn) ''
+      export CUDNN_INCLUDE_DIR=${lib.getLib cudnn}/include
+      export CUDNN_LIB_DIR=${cudnn.lib}/lib
+    ''
+    + lib.optionalString rocmSupport ''
+      export ROCM_PATH=${rocmtoolkit_joined}
+      export ROCM_SOURCE_DIR=${rocmtoolkit_joined}
+      export PYTORCH_ROCM_ARCH="${gpuTargetString}"
+      export CMAKE_CXX_FLAGS="-I${rocmtoolkit_joined}/include -I${rocmtoolkit_joined}/include/rocblas"
+      python tools/amd_build/build_amd.py
+    '';
+
+  # Use pytorch's custom configurations
+  dontUseCmakeConfigure = true;
+
+  # causes possible redefinition of _FORTIFY_SOURCE
+  hardeningDisable = [ "fortify3" ];
+
+  BUILD_NAMEDTENSOR = setBool true;
+  BUILD_DOCS = setBool buildDocs;
+
+  # We only do an imports check, so do not build tests either.
+  BUILD_TEST = setBool false;
+
+  # ninja hook doesn't automatically turn on ninja
+  # because pytorch setup.py is responsible for this
+  CMAKE_GENERATOR = "Ninja";
+
+  # Unlike MKL, oneDNN (née MKLDNN) is FOSS, so we enable support for
+  # it by default. PyTorch currently uses its own vendored version
+  # of oneDNN through Intel iDeep.
+  USE_MKLDNN = setBool mklDnnSupport;
+  USE_MKLDNN_CBLAS = setBool mklDnnSupport;
+
+  # Avoid using pybind11 from git submodule
+  # Also avoids pytorch exporting the headers of pybind11
+  USE_SYSTEM_PYBIND11 = true;
+
+  # Multicore CPU convnet support
+  USE_NNPACK = 1;
+
+  # Explicitly enable MPS for Darwin
+  USE_MPS = setBool stdenv.hostPlatform.isDarwin;
+
+  # building torch.distributed on Darwin is disabled by default
+  # https://pytorch.org/docs/stable/distributed.html#torch.distributed.is_available
+  USE_DISTRIBUTED = setBool true;
+
+  cmakeFlags =
+    [
+      (lib.cmakeFeature "PYTHON_SIX_SOURCE_DIR" "${six.src}")
+      # (lib.cmakeBool "CMAKE_FIND_DEBUG_MODE" true)
+      (lib.cmakeFeature "CUDAToolkit_VERSION" cudaPackages.cudaVersion)
+    ]
+    ++ lib.optionals cudaSupport [
+      # Unbreaks version discovery in enable_language(CUDA) when wrapping nvcc with ccache
+      # Cf. https://gitlab.kitware.com/cmake/cmake/-/issues/26363
+      (lib.cmakeFeature "CMAKE_CUDA_COMPILER_TOOLKIT_VERSION" cudaPackages.cudaVersion)
+    ];
+
+  preBuild = ''
+    export MAX_JOBS=$NIX_BUILD_CORES
+    ${python.pythonOnBuildForHost.interpreter} setup.py build --cmake-only
+    ${cmake}/bin/cmake build
+  '';
+
+  preFixup = ''
+    function join_by { local IFS="$1"; shift; echo "$*"; }
+    function strip2 {
+      IFS=':'
+      read -ra RP <<< $(patchelf --print-rpath $1)
+      IFS=' '
+      RP_NEW=$(join_by : ''${RP[@]:2})
+      patchelf --set-rpath \$ORIGIN:''${RP_NEW} "$1"
+    }
+    for f in $(find ''${out} -name 'libcaffe2*.so')
+    do
+      strip2 $f
+    done
+  '';
+
+  # Override the (weirdly) wrong version set by default. See
+  # https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-449718038
+  # https://github.com/pytorch/pytorch/blob/v1.0.0/setup.py#L267
+  PYTORCH_BUILD_VERSION = version;
+  PYTORCH_BUILD_NUMBER = 0;
+
+  # In-tree builds of NCCL are not supported.
+  # Use NCCL when cudaSupport is enabled and nccl is available.
+  USE_NCCL = setBool useSystemNccl;
+  USE_SYSTEM_NCCL = USE_NCCL;
+  USE_STATIC_NCCL = USE_NCCL;
+
+  # Set the correct Python library path, broken since
+  # https://github.com/pytorch/pytorch/commit/3d617333e
+  PYTHON_LIB_REL_PATH = "${placeholder "out"}/${python.sitePackages}";
+
+  env =
+    {
+      # disable warnings as errors as they break the build on every compiler
+      # bump, among other things.
+      # Also of interest: pytorch ignores CXXFLAGS uses CFLAGS for both C and C++:
+      # https://github.com/pytorch/pytorch/blob/v1.11.0/setup.py#L17
+      NIX_CFLAGS_COMPILE = toString (
+        [
+          "-Wno-error"
+        ]
+        # fix build aarch64-linux build failure with GCC14
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+          "-Wno-error=incompatible-pointer-types"
+        ]
+      );
+      USE_VULKAN = setBool vulkanSupport;
+    }
+    // lib.optionalAttrs vulkanSupport {
+      VULKAN_SDK = shaderc.bin;
+    }
+    // lib.optionalAttrs rocmSupport {
+      AOTRITON_INSTALLED_PREFIX = "${rocmPackages.aotriton}";
+    };
+
+  nativeBuildInputs =
+    [
+      cmake
+      which
+      ninja
+      pybind11
+      pkg-config
+      removeReferencesTo
+    ]
+    ++ lib.optionals cudaSupport (
+      with cudaPackages;
+      [
+        autoAddDriverRunpath
+        cuda_nvcc
+      ]
+    )
+    ++ lib.optionals isCudaJetson [ cudaPackages.autoAddCudaCompatRunpath ]
+    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+
+  buildInputs =
+    [
+      blas
+      blas.provider
+    ]
+    ++ lib.optionals cudaSupport (
+      with cudaPackages;
+      [
+        cuda_cccl # <thrust/*>
+        cuda_cudart # cuda_runtime.h and libraries
+        cuda_cupti # For kineto
+        cuda_nvcc # crt/host_config.h; even though we include this in nativeBuildInputs, it's needed here too
+        cuda_nvml_dev # <nvml.h>
+        cuda_nvrtc
+        cuda_nvtx # -llibNVToolsExt
+        cusparselt
+        libcublas
+        libcufft
+        libcurand
+        libcusolver
+        libcusparse
+      ]
+      ++ lists.optionals (cudaPackages ? cudnn) [ cudnn ]
+      ++ lists.optionals useSystemNccl [
+        # Some platforms do not support NCCL (i.e., Jetson)
+        nccl # Provides nccl.h AND a static copy of NCCL!
+      ]
+      ++ lists.optionals (strings.versionOlder cudaVersion "11.8") [
+        cuda_nvprof # <cuda_profiler_api.h>
+      ]
+      ++ lists.optionals (strings.versionAtLeast cudaVersion "11.8") [
+        cuda_profiler_api # <cuda_profiler_api.h>
+      ]
+    )
+    ++ lib.optionals rocmSupport [ rocmPackages.llvm.openmp ]
+    ++ lib.optionals (cudaSupport || rocmSupport) [ effectiveMagma ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ numactl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_13
+    ]
+    ++ lib.optionals tritonSupport [ _tritonEffective ]
+    ++ lib.optionals MPISupport [ mpi ]
+    ++ lib.optionals rocmSupport [
+      rocmtoolkit_joined
+      rocmPackages.clr # Added separately so setup hook applies
+    ];
+
+  pythonRelaxDeps = [
+    "sympy"
+  ];
+  dependencies =
+    [
+      astunparse
+      expecttest
+      filelock
+      fsspec
+      hypothesis
+      jinja2
+      networkx
+      ninja
+      packaging
+      psutil
+      pyyaml
+      requests
+      sympy
+      types-dataclasses
+      typing-extensions
+
+      # the following are required for tensorboard support
+      pillow
+      six
+      tensorboard
+      protobuf
+
+      # torch/csrc requires `pybind11` at runtime
+      pybind11
+    ]
+    ++ lib.optionals tritonSupport [ _tritonEffective ]
+    ++ lib.optionals vulkanSupport [
+      vulkan-headers
+      vulkan-loader
+    ];
+
+  propagatedCxxBuildInputs =
+    [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+
+  # Tests take a long time and may be flaky, so just sanity-check imports
+  doCheck = false;
+
+  pythonImportsCheck = [ "torch" ];
+
+  nativeCheckInputs = [
+    hypothesis
+    ninja
+    psutil
+  ];
+
+  checkPhase =
+    with lib.versions;
+    with lib.strings;
+    concatStringsSep " " [
+      "runHook preCheck"
+      "${python.interpreter} test/run_test.py"
+      "--exclude"
+      (concatStringsSep " " [
+        "utils" # utils requires git, which is not allowed in the check phase
+
+        # "dataloader" # psutils correctly finds and triggers multiprocessing, but is too sandboxed to run -- resulting in numerous errors
+        # ^^^^^^^^^^^^ NOTE: while test_dataloader does return errors, these are acceptable errors and do not interfere with the build
+
+        # tensorboard has acceptable failures for pytorch 1.3.x due to dependencies on tensorboard-plugins
+        (optionalString (majorMinor version == "1.3") "tensorboard")
+      ])
+      "runHook postCheck"
+    ];
+
+  pythonRemoveDeps = [
+    # In our dist-info the name is just "triton"
+    "pytorch-triton-rocm"
+  ];
+
+  postInstall =
+    ''
+      find "$out/${python.sitePackages}/torch/include" "$out/${python.sitePackages}/torch/lib" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
+
+      mkdir $dev
+
+      # CppExtension requires that include files are packaged with the main
+      # python library output; which is why they are copied here.
+      cp -r $out/${python.sitePackages}/torch/include $dev/include
+
+      # Cmake files under /share are different and can be safely moved. This
+      # avoids unnecessary closure blow-up due to apple sdk references when
+      # USE_DISTRIBUTED is enabled.
+      mv $out/${python.sitePackages}/torch/share $dev/share
+
+      # Fix up library paths for split outputs
+      substituteInPlace \
+        $dev/share/cmake/Torch/TorchConfig.cmake \
+        --replace-fail \''${TORCH_INSTALL_PREFIX}/lib "$lib/lib"
+
+      substituteInPlace \
+        $dev/share/cmake/Caffe2/Caffe2Targets-release.cmake \
+        --replace-fail \''${_IMPORT_PREFIX}/lib "$lib/lib"
+
+      mkdir $lib
+      mv $out/${python.sitePackages}/torch/lib $lib/lib
+      ln -s $lib/lib $out/${python.sitePackages}/torch/lib
+    ''
+    + lib.optionalString rocmSupport ''
+      substituteInPlace $dev/share/cmake/Tensorpipe/TensorpipeTargets-release.cmake \
+        --replace-fail "\''${_IMPORT_PREFIX}/lib64" "$lib/lib"
+
+      substituteInPlace $dev/share/cmake/ATen/ATenConfig.cmake \
+        --replace-fail "/build/source/torch/include" "$dev/include"
+    '';
+
+  postFixup =
+    ''
+      mkdir -p "$cxxdev/nix-support"
+      printWords "''${propagatedCxxBuildInputs[@]}" >> "$cxxdev/nix-support/propagated-build-inputs"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      for f in $(ls $lib/lib/*.dylib); do
+          install_name_tool -id $lib/lib/$(basename $f) $f || true
+      done
+
+      install_name_tool -change @rpath/libshm.dylib $lib/lib/libshm.dylib $lib/lib/libtorch_python.dylib
+      install_name_tool -change @rpath/libtorch.dylib $lib/lib/libtorch.dylib $lib/lib/libtorch_python.dylib
+      install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libtorch_python.dylib
+
+      install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libtorch.dylib
+
+      install_name_tool -change @rpath/libtorch.dylib $lib/lib/libtorch.dylib $lib/lib/libshm.dylib
+      install_name_tool -change @rpath/libc10.dylib $lib/lib/libc10.dylib $lib/lib/libshm.dylib
+    '';
+
+  # See https://github.com/NixOS/nixpkgs/issues/296179
+  #
+  # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
+  # it when it is needed at runtime.
+  extraRunpaths = lib.optionals cudaSupport [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];
+  postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "postPatchelfPhase" ];
+  postPatchelfPhase = ''
+    while IFS= read -r -d $'\0' elf ; do
+      for extra in $extraRunpaths ; do
+        echo patchelf "$elf" --add-rpath "$extra" >&2
+        patchelf "$elf" --add-rpath "$extra"
+      done
+    done < <(
+      find "''${!outputLib}" "$out" -type f -iname '*.so' -print0
+    )
+  '';
+
+  # Builds in 2+h with 2 cores, and ~15m with a big-parallel builder.
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  passthru = {
+    inherit
+      cudaSupport
+      cudaPackages
+      rocmSupport
+      rocmPackages
+      unroll-src
+      ;
+    cudaCapabilities = if cudaSupport then supportedCudaCapabilities else [ ];
+    # At least for 1.10.2 `torch.fft` is unavailable unless BLAS provider is MKL. This attribute allows for easy detection of its availability.
+    blasProvider = blas.provider;
+    # To help debug when a package is broken due to CUDA support
+    inherit brokenConditions;
+    tests = callPackage ../tests { };
+  };
+
+  meta = {
+    changelog = "https://github.com/pytorch/pytorch/releases/tag/v${version}";
+    # keep PyTorch in the description so the package can be found under that name on search.nixos.org
+    description = "PyTorch: Tensors and Dynamic neural networks in Python with strong GPU acceleration";
+    homepage = "https://pytorch.org/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      teh
+      thoughtpolice
+      tscholak
+    ]; # tscholak esp. for darwin-related builds
+    platforms =
+      lib.platforms.linux
+      ++ lib.optionals (!cudaSupport && !rocmSupport) lib.platforms.darwin;
+    broken = builtins.any trivial.id (builtins.attrValues brokenConditions);
+  };
+}
diff --git a/pkgs/development/python-modules/torch/source/disable-cmake-mkl-rpath.patch b/pkgs/development/python-modules/torch/source/disable-cmake-mkl-rpath.patch
new file mode 100644
index 000000000000..bbb1bc2e5b9f
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/disable-cmake-mkl-rpath.patch
@@ -0,0 +1,17 @@
+diff --git a/cmake/public/mkl.cmake b/cmake/public/mkl.cmake
+index 2f6d1fd905..f30464be07 100644
+--- a/cmake/public/mkl.cmake
++++ b/cmake/public/mkl.cmake
+@@ -16,12 +16,6 @@ foreach(MKL_LIB IN LISTS MKL_LIBRARIES)
+   endif()
+ endforeach()
+ 
+-# TODO: This is a hack, it will not pick up architecture dependent
+-# MKL libraries correctly; see https://github.com/pytorch/pytorch/issues/73008
+-set_property(
+-  TARGET caffe2::mkl PROPERTY INTERFACE_LINK_DIRECTORIES
+-  ${MKL_ROOT}/lib ${MKL_ROOT}/lib/intel64 ${MKL_ROOT}/lib/intel64_win ${MKL_ROOT}/lib/win-x64)
+-
+ if(UNIX)
+   if(USE_STATIC_MKL)
+     foreach(MKL_LIB_PATH IN LISTS MKL_LIBRARIES)
diff --git a/pkgs/development/python-modules/torch/source/fix-cmake-cuda-toolkit.patch b/pkgs/development/python-modules/torch/source/fix-cmake-cuda-toolkit.patch
new file mode 100644
index 000000000000..9767d8fee308
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/fix-cmake-cuda-toolkit.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c4cd4b2c2a..e983b21353 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1319,10 +1319,6 @@ if(BUILD_SHARED_LIBS)
+     DIRECTORY ${PROJECT_SOURCE_DIR}/cmake/Modules_CUDA_fix
+     DESTINATION share/cmake/Caffe2/
+     COMPONENT dev)
+-  install(
+-    FILES ${PROJECT_SOURCE_DIR}/cmake/Modules/FindCUDAToolkit.cmake
+-    DESTINATION share/cmake/Caffe2/
+-    COMPONENT dev)
+   install(
+     FILES ${PROJECT_SOURCE_DIR}/cmake/Modules/FindCUSPARSELT.cmake
+     DESTINATION share/cmake/Caffe2/
diff --git a/pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch b/pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch
new file mode 100644
index 000000000000..9511191ca926
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/pytorch-pr-108847.patch
@@ -0,0 +1,31 @@
+From bf4050edab9f294a8e0060c47f906cd7a80f25a2 Mon Sep 17 00:00:00 2001
+From: Samuel Ainsworth <skainsworth@gmail.com>
+Date: Sat, 9 Sep 2023 02:04:09 +0000
+Subject: [PATCH] Dependencies.cmake: support building against CUPTI outside of
+ CUDA_SOURCE_DIR
+
+Limitation discovered in https://github.com/NixOS/nixpkgs/pull/249259.
+---
+ cmake/Dependencies.cmake | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/cmake/Dependencies.cmake b/cmake/Dependencies.cmake
+index 0602d534dc4c14..5f6a5f79f3e3dc 100644
+--- a/cmake/Dependencies.cmake
++++ b/cmake/Dependencies.cmake
+@@ -1879,6 +1879,7 @@ if(USE_KINETO)
+         ${CUDA_SOURCE_DIR}/extras/CUPTI/lib64
+         ${CUDA_SOURCE_DIR}/lib
+         ${CUDA_SOURCE_DIR}/lib64
++        $ENV{CUPTI_LIBRARY_DIR}
+         NO_DEFAULT_PATH)
+ 
+     find_path(CUPTI_INCLUDE_DIR cupti.h PATHS
+@@ -1886,6 +1887,7 @@ if(USE_KINETO)
+         ${CUDA_INCLUDE_DIRS}
+         ${CUDA_SOURCE_DIR}
+         ${CUDA_SOURCE_DIR}/include
++        $ENV{CUPTI_INCLUDE_DIR}
+         NO_DEFAULT_PATH)
+ 
+     if(CUPTI_LIBRARY_PATH AND CUPTI_INCLUDE_DIR)
diff --git a/pkgs/development/python-modules/torch/source/src.nix b/pkgs/development/python-modules/torch/source/src.nix
new file mode 100644
index 000000000000..24c39ff9e375
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/src.nix
@@ -0,0 +1,690 @@
+{
+  version,
+  fetchFromGitLab,
+  fetchFromGitHub,
+  runCommand,
+}:
+assert version == "2.6.0";
+(rec {
+  src_asmjit = fetchFromGitHub {
+    owner = "asmjit";
+    repo = "asmjit";
+    rev = "d3fbf7c9bc7c1d1365a94a45614b91c5a3706b81";
+    hash = "sha256-0Wv9dxrh9GfajTFb+NpguqqSWH0mqJAj03bxFVJbft8=";
+  };
+  src_benchmark = fetchFromGitHub {
+    owner = "google";
+    repo = "benchmark";
+    rev = "0d98dba29d66e93259db7daa53a9327df767a415";
+    hash = "sha256-yUiFxi80FWBmTZgqmqTMf9oqcBeg3o4I4vKd4djyRWY=";
+  };
+  src_benchmark_opentelemetry-cpp = fetchFromGitHub {
+    owner = "google";
+    repo = "benchmark";
+    rev = "d572f4777349d43653b21d6c2fc63020ab326db2";
+    hash = "sha256-gg3g/0Ki29FnGqKv9lDTs5oA9NjH23qQ+hTdVtSU+zo=";
+  };
+  src_benchmark_protobuf = fetchFromGitHub {
+    owner = "google";
+    repo = "benchmark";
+    rev = "5b7683f49e1e9223cf9927b24f6fd3d6bd82e3f8";
+    hash = "sha256-iFRgjLkftuszAqBnmS9GXU8BwYnabmwMAQyw19sfjb4=";
+  };
+  src_civetweb = fetchFromGitHub {
+    owner = "civetweb";
+    repo = "civetweb";
+    rev = "eefb26f82b233268fc98577d265352720d477ba4";
+    hash = "sha256-Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";
+  };
+  src_clang-cindex-python3 = fetchFromGitHub {
+    owner = "wjakob";
+    repo = "clang-cindex-python3";
+    rev = "6a00cbc4a9b8e68b71caf7f774b3f9c753ae84d5";
+    hash = "sha256-IDUIuAvgCzWaHoTJUZrH15bqoVcP8bZk+Gs1Ae6/CpY=";
+  };
+  src_composable_kernel = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "composable_kernel";
+    rev = "50ee4267e27b875d149e642f4cebd47be1dc3b57";
+    hash = "sha256-COkyf+FZzX6OdOPCHkP2bXsVvSXK9UR9s7RHWRtIXUE=";
+  };
+  src_cpp-httplib = fetchFromGitHub {
+    owner = "yhirose";
+    repo = "cpp-httplib";
+    rev = "3b6597bba913d51161383657829b7e644e59c006";
+    hash = "sha256-dd9NckF1mGhQOyV1LO07QyP51l1kSpYQOH0GkG4v2eE=";
+  };
+  src_cpr = fetchFromGitHub {
+    owner = "libcpr";
+    repo = "cpr";
+    rev = "871ed52d350214a034f6ef8a3b8f51c5ce1bd400";
+    hash = "sha256-TxoDCIa7pS+nfI8hNiGIRQKpYNrKSd1yCXPfVXPcRW8=";
+  };
+  src_cpuinfo = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "cpuinfo";
+    rev = "1e83a2fdd3102f65c6f1fb602c1b320486218a99";
+    hash = "sha256-28cFACca+NYE8oKlP5aWXNCLeEjhWqJ6gRnFI+VxDvg=";
+  };
+  src_cpuinfo_fbgemm = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "cpuinfo";
+    rev = "ed8b86a253800bafdb7b25c5c399f91bff9cb1f3";
+    hash = "sha256-YRqBU83AjxbSE5zquhi4iIiJna/qFWA0jo2GBifqzi8=";
+  };
+  src_cudnn-frontend = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cudnn-frontend";
+    rev = "936021bfed8c91dc416af1588b2c4eca631a9e45";
+    hash = "sha256-hKqIWGxVco1qkKxDZjc+pUisIcYJwFjZobJZg1WgDvY=";
+  };
+  src_cutlass = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cutlass";
+    rev = "bbe579a9e3beb6ea6626d9227ec32d0dae119a49";
+    hash = "sha256-81O80F3MMOn22N9UaXLU6/9DTVWenYvKhLTHoxw8EEU=";
+  };
+  src_cutlass_fbgemm = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cutlass";
+    rev = "fc9ebc645b63f3a6bc80aaefde5c063fb72110d6";
+    hash = "sha256-e2SwXNNwjl/1fV64b+mOJvwGDYeO1LFcqZGbNten37U=";
+  };
+  src_DCGM = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "DCGM";
+    rev = "ffde4e54bc7249a6039a5e6b45b395141e1217f9";
+    hash = "sha256-jlnq25byEep7wRF3luOIGaiaYjqSVaTBx02N6gE/ox8=";
+  };
+  src_dynolog = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = "dynolog";
+    rev = "7d04a0053a845370ae06ce317a22a48e9edcc74e";
+    hash = "sha256-Je6wAz+uJ/AiAnSZVQ4+pGajZ8DymS0qI9ekB8fGYOo=";
+  };
+  src_eigen = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "libeigen";
+    repo = "eigen";
+    rev = "3147391d946bb4b6c68edd901f2add6ac1f31f8c";
+    hash = "sha256-1/4xMetKMDOgZgzz3WMxfHUEpmdAm52RqZvz6i0mLEw=";
+  };
+  src_fbgemm = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "fbgemm";
+    rev = "dbc3157bf256f1339b3fa1fef2be89ac4078be0e";
+    hash = "sha256-PJiFtLnPA6IgxZ2sXIcyyjFRGtb+sG5y2hiWEwFuBOU=";
+  };
+  src_fbjni = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = "fbjni";
+    rev = "7e1e1fe3858c63c251c637ae41a20de425dde96f";
+    hash = "sha256-PsgUHtCE3dNR2QdUnRjrXb0ZKZNGwFkA8RWYkZEklEY=";
+  };
+  src_flatbuffers = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    rev = "01834de25e4bf3975a9a00e816292b1ad0fe184b";
+    hash = "sha256-h0lF7jf1cDVVyqhUCi7D0NoZ3b4X/vWXsFplND80lGs=";
+  };
+  src_fmt = fetchFromGitHub {
+    owner = "fmtlib";
+    repo = "fmt";
+    rev = "0c9fce2ffefecfdce794e1859584e25877b7b592";
+    hash = "sha256-IKNt4xUoVi750zBti5iJJcCk3zivTt7nU12RIf8pM+0=";
+  };
+  src_fmt_dynolog = fetchFromGitHub {
+    owner = "fmtlib";
+    repo = "fmt";
+    rev = "cd4af11efc9c622896a3e4cb599fa28668ca3d05";
+    hash = "sha256-Ks3UG3V0Pz6qkKYFhy71ZYlZ9CPijO6GBrfMqX5zAp8=";
+  };
+  src_fmt_kineto = fetchFromGitHub {
+    owner = "fmtlib";
+    repo = "fmt";
+    rev = "0041a40c1350ba702d475b9c4ad62da77caea164";
+    hash = "sha256-PtzSB2mekUT7bjhXC/+F5UpSUvcdIkXTWnIz+jkAUuU=";
+  };
+  src_FP16 = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "FP16";
+    rev = "4dfe081cf6bcd15db339cf2680b9281b8451eeb3";
+    hash = "sha256-B27LtVnL52niaFgPW0pp5Uulub/Q3NvtSDkJNahrSBk=";
+  };
+  src_FXdiv = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "FXdiv";
+    rev = "b408327ac2a15ec3e43352421954f5b1967701d1";
+    hash = "sha256-BEjscsejYVhRxDAmah5DT3+bglp8G5wUTTYL7+HjWds=";
+  };
+  src_gemmlowp = fetchFromGitHub {
+    owner = "google";
+    repo = "gemmlowp";
+    rev = "3fb5c176c17c765a3492cd2f0321b0dab712f350";
+    hash = "sha256-G3PAf9j7Tb4dUoaV9Tmxkkfu3v+w0uFbZ+MWS68tlRw=";
+  };
+  src_gflags = fetchFromGitHub {
+    owner = "gflags";
+    repo = "gflags";
+    rev = "e171aa2d15ed9eb17054558e0b3a6a413bb01067";
+    hash = "sha256-4NLd/p72H7ZiFCCVjTfM/rDvZ8CVPMxYpnJ2O1od8ZA=";
+  };
+  src_gflags_gflags = fetchFromGitHub {
+    owner = "gflags";
+    repo = "gflags";
+    rev = "8411df715cf522606e3b1aca386ddfc0b63d34b4";
+    hash = "sha256-Bb4g64u5a0QRWwDl1ryNXmht6NKFWPW9bAF07yYRJ6I=";
+  };
+  src_glog = fetchFromGitHub {
+    owner = "google";
+    repo = "glog";
+    rev = "b33e3bad4c46c8a6345525fd822af355e5ef9446";
+    hash = "sha256-xqRp9vaauBkKz2CXbh/Z4TWqhaUtqfbsSlbYZR/kW9s=";
+  };
+  src_gloo = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = "gloo";
+    rev = "5354032ea08eadd7fc4456477f7f7c6308818509";
+    hash = "sha256-JMLtxyQz7jechJ5DmMq0guOfL9leI6khdI9g/5Ckgfc=";
+  };
+  src_googletest = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "b514bdc898e2951020cbdca1304b75f5950d1f59";
+    hash = "sha256-1OJ2SeSscRBNr7zZ/a8bJGIqAnhkg45re0j3DtPfcXM=";
+  };
+  src_googletest_dynolog = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "58d77fa8070e8cec2dc1ed015d66b454c8d78850";
+    hash = "sha256-W+OxRTVtemt2esw4P7IyGWXOonUN5ZuscjvzqkYvZbM=";
+  };
+  src_googletest_fbgemm = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "cbf019de22c8dd37b2108da35b2748fd702d1796";
+    hash = "sha256-G6NihPly7czG2NOX66kFfcf5ya+XRrUWt4SP1Y9JPzs=";
+  };
+  src_googletest_kineto = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "7aca84427f224eeed3144123d5230d5871e93347";
+    hash = "sha256-ML144v86Kb9KSyxpqn8+XdKeU8r53PiMyh2ZzNYDyZU=";
+  };
+  src_googletest_opentelemetry-cpp = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "b796f7d44681514f58a683a3a71ff17c94edb0c1";
+    hash = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
+  };
+  src_googletest_prometheus-cpp = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "e2239ee6043f73722e7aa812a459f54a28552929";
+    hash = "sha256-SjlJxushfry13RGA7BCjYC9oZqV4z6x8dOiHfl/wpF0=";
+  };
+  src_googletest_protobuf = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "5ec7f0c4a113e2f18ac2c6cc7df51ad6afc24081";
+    hash = "sha256-Zh7t6kOabEZxIuTwREerNSgbZLPnGWv78h0wQQAIuT4=";
+  };
+  src_googletest_tensorpipe = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "aee0f9d9b5b87796ee8a0ab26b7587ec30e8858e";
+    hash = "sha256-L2HR+QTQmagk92JiuW3TRx47so33xQvewdeYL1ipUPs=";
+  };
+  src_GSL = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "GSL";
+    rev = "6f4529395c5b7c2d661812257cd6780c67e54afa";
+    hash = "sha256-sNTDH1ohz+rcnBvA5KkarHKdRMQPW0c2LeSVPdEYx6Q=";
+  };
+  src_hipify_torch = fetchFromGitHub {
+    owner = "ROCmSoftwarePlatform";
+    repo = "hipify_torch";
+    rev = "23f53b025b466d8ec3c45d52290d3442f7fbe6b1";
+    hash = "sha256-ohbGKy0sxa5pQy9EwsZk2UWmjveCZaJu/PEK2MLbjII=";
+  };
+  src_ideep = fetchFromGitHub {
+    owner = "intel";
+    repo = "ideep";
+    rev = "c7ccd5bdbe5434ba156f4e856dcef0601637334b";
+    hash = "sha256-/u3wJQl49tBw/QNVDBXL+eNSRCuvltso7g1+siIhlXM=";
+  };
+  src_ittapi = fetchFromGitHub {
+    owner = "intel";
+    repo = "ittapi";
+    rev = "5b8a7d7422611c3a0d799fb5fc5dd4abfae35b42";
+    hash = "sha256-VxJky2TF3RcIMqjNaAK/mvpC0afkwpAsY0cD6Ergkls=";
+  };
+  src_json = fetchFromGitHub {
+    owner = "nlohmann";
+    repo = "json";
+    rev = "87cda1d6646592ac5866dc703c8e1839046a6806";
+    hash = "sha256-lXYJGWwLyQPqvxnDRWoDLXdjiD81r1eNHi7vRdbIuJ0=";
+  };
+  src_json_dynolog = fetchFromGitHub {
+    owner = "nlohmann";
+    repo = "json";
+    rev = "4f8fba14066156b73f1189a2b8bd568bde5284c5";
+    hash = "sha256-DTsZrdB9GcaNkx7ZKxcgCA3A9ShM5icSF0xyGguJNbk=";
+  };
+  src_json_opentelemetry-cpp = fetchFromGitHub {
+    owner = "nlohmann";
+    repo = "json";
+    rev = "bc889afb4c5bf1c0d8ee29ef35eaaf4c8bef8a5d";
+    hash = "sha256-SUdhIV7tjtacf5DkoWk9cnkfyMlrkg8ZU7XnPZd22Tw=";
+  };
+  src_kineto = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "kineto";
+    rev = "338140f58a28d599da3434ced4fd2d75dd1a213d";
+    hash = "sha256-ydHUYB2m7dbbqBtLordZUCraewU0Q4m/ohBXNKtqHnw=";
+  };
+  src_libnop = fetchFromGitHub {
+    owner = "google";
+    repo = "libnop";
+    rev = "910b55815be16109f04f4180e9adee14fb4ce281";
+    hash = "sha256-AsPZt+ylfdGpytQ1RoQljKeXE2uGkGONCaWzLK2sZhA=";
+  };
+  src_libuv = fetchFromGitHub {
+    owner = "libuv";
+    repo = "libuv";
+    rev = "1dff88e5161cba5c59276d2070d2e304e4dcb242";
+    hash = "sha256-i6AYD1Ony0L2+3yWK6bxOfwoZEvd9qCg33QSqA7bRXI=";
+  };
+  src_mimalloc = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "mimalloc";
+    rev = "b66e3214d8a104669c2ec05ae91ebc26a8f5ab78";
+    hash = "sha256-uwuqln08Hx1d2l7GNn8/8hzOA1Pmzob5g17XgFb+blg=";
+  };
+  src_mkl-dnn = fetchFromGitHub {
+    owner = "intel";
+    repo = "mkl-dnn";
+    rev = "66f0cb9eb66affd2da3bf5f8d897376f04aae6af";
+    hash = "sha256-/ERkk6bgGEKoJEVdnBxMFEzB8pii71t3zQZNtyg+TdQ=";
+  };
+  src_nccl = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nccl";
+    rev = "ab2b89c4c339bd7f816fbc114a4b05d386b66290";
+    hash = "sha256-IF2tILwW8XnzSmfn7N1CO7jXL95gUp02guIW5n1eaig=";
+  };
+  src_NNPACK = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "NNPACK";
+    rev = "c07e3a0400713d546e0dea2d5466dd22ea389c73";
+    hash = "sha256-GzF53u1ELtmEH3WbBzGBemlQhjj3EIKB+37wMtSYE2g=";
+  };
+  src_NVTX = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "NVTX";
+    rev = "e170594ac7cf1dac584da473d4ca9301087090c1";
+    hash = "sha256-n34BPxRnAW301ba1lXqSlGh7jaPqNjpp45GnJ+yDapI=";
+  };
+  src_onnx = fetchFromGitHub {
+    owner = "onnx";
+    repo = "onnx";
+    rev = "b8baa8446686496da4cc8fda09f2b6fe65c2a02c";
+    hash = "sha256-9oORW0YlQ6SphqfbjcYb0dTlHc+1gzy9quH/Lj6By8Q=";
+  };
+  src_opentelemetry-cpp = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-cpp";
+    rev = "a799f4aed9c94b765dcdaabaeab7d5e7e2310878";
+    hash = "sha256-jLRUpB9aDvxsc7B42b08vN2rygN/ycgOyt78i2Hms0Q=";
+  };
+  src_opentelemetry-proto = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-proto";
+    rev = "4ca4f0335c63cda7ab31ea7ed70d6553aee14dce";
+    hash = "sha256-A14YrqvBAEBBPzvxcNVY2sJok+54/mHKNQPRaf9QLzs=";
+  };
+  src_opentracing-cpp = fetchFromGitHub {
+    owner = "opentracing";
+    repo = "opentracing-cpp";
+    rev = "06b57f48ded1fa3bdd3d4346f6ef29e40e08eaf5";
+    hash = "sha256-XlQi26ynXKDwA86DwsDw+hhKR8bcdnrtFH1CpAzVlLs=";
+  };
+  src_PeachPy = fetchFromGitHub {
+    owner = "malfet";
+    repo = "PeachPy";
+    rev = "f45429b087dd7d5bc78bb40dc7cf06425c252d67";
+    hash = "sha256-eyhfnOOZPtsJwjkF6ybv3F77fyjaV6wzgu+LxadZVw0=";
+  };
+  src_pfs = fetchFromGitHub {
+    owner = "dtrugman";
+    repo = "pfs";
+    rev = "f68a2fa8ea36c783bdd760371411fcb495aa3150";
+    hash = "sha256-VB7/7hi4vZKgpjpgir+CyWIMwoNLHGRIXPJvVOn8Pq4=";
+  };
+  src_pocketfft = fetchFromGitHub {
+    owner = "mreineck";
+    repo = "pocketfft";
+    rev = "9d3ab05a7fffbc71a492bc6a17be034e83e8f0fe";
+    hash = "sha256-RSbimayr8Np7YP0aUo1MNusFmhi9jjDfgGXbiISR+/8=";
+  };
+  src_prometheus-cpp = fetchFromGitHub {
+    owner = "jupp0r";
+    repo = "prometheus-cpp";
+    rev = "c9ffcdda9086ffd9e1283ea7a0276d831f3c8a8d";
+    hash = "sha256-qx6oBxd0YrUyFq+7ArnKBqOwrl5X8RS9nErhRDUJ7+8=";
+  };
+  src_protobuf = fetchFromGitHub {
+    owner = "protocolbuffers";
+    repo = "protobuf";
+    rev = "d1eca4e4b421cd2997495c4b4e65cea6be4e9b8a";
+    hash = "sha256-InCW/Sb4E7dQeg3VHgpCtm91qqfh0Qpmu4ZzKffacOQ=";
+  };
+  src_psimd = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "psimd";
+    rev = "072586a71b55b7f8c584153d223e95687148a900";
+    hash = "sha256-lV+VZi2b4SQlRYrhKx9Dxc6HlDEFz3newvcBjTekupo=";
+  };
+  src_pthreadpool = fetchFromGitHub {
+    owner = "google";
+    repo = "pthreadpool";
+    rev = "b92447772365661680f486e39a91dfe6675adafc";
+    hash = "sha256-lRY+5sYv/KOuVngsrODRa4/yj1CDmZBW2HuKEbjsY+0=";
+  };
+  src_pybind11 = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    rev = "a2e59f0e7065404b44dfe92a28aca47ba1378dc4";
+    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
+  };
+  src_pybind11_onnx = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    rev = "3e9dfa2866941655c56877882565e7577de6fc7b";
+    hash = "sha256-DVkI5NxM5uME9m3PFYVpJOOa2j+yjL6AJn76fCTv2nE=";
+  };
+  src_pybind11_tensorpipe = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    rev = "a23996fce38ff6ccfbcdc09f1e63f2c4be5ea2ef";
+    hash = "sha256-3TALLHJAeWCSf88oBgLyyUoI/HyWGasAcAy4fGOQt04=";
+  };
+  src_pytorch = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "pytorch";
+    rev = "v2.6.0";
+    hash = "sha256-X58OPtnPplEFtzOrQzyYRwdTmaoWEOGWWF5v6y+vaWo=";
+  };
+  src_sleef = fetchFromGitHub {
+    owner = "shibatch";
+    repo = "sleef";
+    rev = "60e76d2bce17d278b439d9da17177c8f957a9e9b";
+    hash = "sha256-JfARLkdt4je8ll+oqPGJqzUCQbsXoJ0bbX3jf0aHd0o=";
+  };
+  src_tensorpipe = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "tensorpipe";
+    rev = "52791a2fd214b2a9dc5759d36725909c1daa7f2e";
+    hash = "sha256-i+CtjNFPDUzFCPxP0//jMLJDrQoorg0On9NfoVaMUxI=";
+  };
+  src_vcpkg = fetchFromGitHub {
+    owner = "Microsoft";
+    repo = "vcpkg";
+    rev = "8eb57355a4ffb410a2e94c07b4dca2dffbee8e50";
+    hash = "sha256-u+4vyOphnowoaZgfkCbzF7Q4tuz2GN1bHylaKw352Lc=";
+  };
+  src_VulkanMemoryAllocator = fetchFromGitHub {
+    owner = "GPUOpen-LibrariesAndSDKs";
+    repo = "VulkanMemoryAllocator";
+    rev = "a6bfc237255a6bac1513f7c1ebde6d8aed6b5191";
+    hash = "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I=";
+  };
+  src_XNNPACK = fetchFromGitHub {
+    owner = "google";
+    repo = "XNNPACK";
+    rev = "4ea82e595b36106653175dcb04b2aa532660d0d8";
+    hash = "sha256-5IubxhCW5E6xzrOLfJzWPrPeftaxXApTx09p6B3NPgo=";
+  };
+  src_asmjit_recursive = src_asmjit;
+  src_benchmark_recursive = src_benchmark;
+  src_benchmark_opentelemetry-cpp_recursive = src_benchmark_opentelemetry-cpp;
+  src_benchmark_protobuf_recursive = src_benchmark_protobuf;
+  src_civetweb_recursive = src_civetweb;
+  src_clang-cindex-python3_recursive = src_clang-cindex-python3;
+  src_composable_kernel_recursive = src_composable_kernel;
+  src_cpp-httplib_recursive = src_cpp-httplib;
+  src_cpr_recursive = src_cpr;
+  src_cpuinfo_recursive = src_cpuinfo;
+  src_cpuinfo_fbgemm_recursive = src_cpuinfo_fbgemm;
+  src_cudnn-frontend_recursive = src_cudnn-frontend;
+  src_cutlass_recursive = src_cutlass;
+  src_cutlass_fbgemm_recursive = src_cutlass_fbgemm;
+  src_DCGM_recursive = src_DCGM;
+  src_dynolog_recursive = runCommand "dynolog" { } ''
+    cp -r ${src_dynolog} $out
+    chmod u+w $out/third_party/cpr
+    cp -r ${src_cpr_recursive}/* $out/third_party/cpr
+    chmod u+w $out/third_party/DCGM
+    cp -r ${src_DCGM_recursive}/* $out/third_party/DCGM
+    chmod u+w $out/third_party/fmt
+    cp -r ${src_fmt_dynolog_recursive}/* $out/third_party/fmt
+    chmod u+w $out/third_party/gflags
+    cp -r ${src_gflags_recursive}/* $out/third_party/gflags
+    chmod u+w $out/third_party/glog
+    cp -r ${src_glog_recursive}/* $out/third_party/glog
+    chmod u+w $out/third_party/googletest
+    cp -r ${src_googletest_dynolog_recursive}/* $out/third_party/googletest
+    chmod u+w $out/third_party/json
+    cp -r ${src_json_dynolog_recursive}/* $out/third_party/json
+    chmod u+w $out/third_party/pfs
+    cp -r ${src_pfs_recursive}/* $out/third_party/pfs
+  '';
+  src_eigen_recursive = src_eigen;
+  src_fbgemm_recursive = runCommand "fbgemm" { } ''
+    cp -r ${src_fbgemm} $out
+    chmod u+w $out/third_party/asmjit
+    cp -r ${src_asmjit_recursive}/* $out/third_party/asmjit
+    chmod u+w $out/third_party/cpuinfo
+    cp -r ${src_cpuinfo_fbgemm_recursive}/* $out/third_party/cpuinfo
+    chmod u+w $out/third_party/cutlass
+    cp -r ${src_cutlass_fbgemm_recursive}/* $out/third_party/cutlass
+    chmod u+w $out/third_party/googletest
+    cp -r ${src_googletest_fbgemm_recursive}/* $out/third_party/googletest
+    chmod u+w $out/third_party/hipify_torch
+    cp -r ${src_hipify_torch_recursive}/* $out/third_party/hipify_torch
+  '';
+  src_fbjni_recursive = src_fbjni;
+  src_flatbuffers_recursive = src_flatbuffers;
+  src_fmt_recursive = src_fmt;
+  src_fmt_dynolog_recursive = src_fmt_dynolog;
+  src_fmt_kineto_recursive = src_fmt_kineto;
+  src_FP16_recursive = src_FP16;
+  src_FXdiv_recursive = src_FXdiv;
+  src_gemmlowp_recursive = src_gemmlowp;
+  src_gflags_recursive = runCommand "gflags" { } ''
+    cp -r ${src_gflags} $out
+    chmod u+w $out/doc
+    cp -r ${src_gflags_gflags_recursive}/* $out/doc
+  '';
+  src_gflags_gflags_recursive = src_gflags_gflags;
+  src_glog_recursive = src_glog;
+  src_gloo_recursive = src_gloo;
+  src_googletest_recursive = src_googletest;
+  src_googletest_dynolog_recursive = src_googletest_dynolog;
+  src_googletest_fbgemm_recursive = src_googletest_fbgemm;
+  src_googletest_kineto_recursive = src_googletest_kineto;
+  src_googletest_opentelemetry-cpp_recursive = src_googletest_opentelemetry-cpp;
+  src_googletest_prometheus-cpp_recursive = src_googletest_prometheus-cpp;
+  src_googletest_protobuf_recursive = src_googletest_protobuf;
+  src_googletest_tensorpipe_recursive = src_googletest_tensorpipe;
+  src_GSL_recursive = src_GSL;
+  src_hipify_torch_recursive = src_hipify_torch;
+  src_ideep_recursive = runCommand "ideep" { } ''
+    cp -r ${src_ideep} $out
+    chmod u+w $out/mkl-dnn
+    cp -r ${src_mkl-dnn_recursive}/* $out/mkl-dnn
+  '';
+  src_ittapi_recursive = src_ittapi;
+  src_json_recursive = src_json;
+  src_json_dynolog_recursive = src_json_dynolog;
+  src_json_opentelemetry-cpp_recursive = src_json_opentelemetry-cpp;
+  src_kineto_recursive = runCommand "kineto" { } ''
+    cp -r ${src_kineto} $out
+    chmod u+w $out/libkineto/third_party/dynolog
+    cp -r ${src_dynolog_recursive}/* $out/libkineto/third_party/dynolog
+    chmod u+w $out/libkineto/third_party/fmt
+    cp -r ${src_fmt_kineto_recursive}/* $out/libkineto/third_party/fmt
+    chmod u+w $out/libkineto/third_party/googletest
+    cp -r ${src_googletest_kineto_recursive}/* $out/libkineto/third_party/googletest
+  '';
+  src_libnop_recursive = src_libnop;
+  src_libuv_recursive = src_libuv;
+  src_mimalloc_recursive = src_mimalloc;
+  src_mkl-dnn_recursive = src_mkl-dnn;
+  src_nccl_recursive = src_nccl;
+  src_NNPACK_recursive = src_NNPACK;
+  src_NVTX_recursive = src_NVTX;
+  src_onnx_recursive = runCommand "onnx" { } ''
+    cp -r ${src_onnx} $out
+    chmod u+w $out/third_party/pybind11
+    cp -r ${src_pybind11_onnx_recursive}/* $out/third_party/pybind11
+  '';
+  src_opentelemetry-cpp_recursive = runCommand "opentelemetry-cpp" { } ''
+    cp -r ${src_opentelemetry-cpp} $out
+    chmod u+w $out/third_party/benchmark
+    cp -r ${src_benchmark_opentelemetry-cpp_recursive}/* $out/third_party/benchmark
+    chmod u+w $out/third_party/googletest
+    cp -r ${src_googletest_opentelemetry-cpp_recursive}/* $out/third_party/googletest
+    chmod u+w $out/third_party/ms-gsl
+    cp -r ${src_GSL_recursive}/* $out/third_party/ms-gsl
+    chmod u+w $out/third_party/nlohmann-json
+    cp -r ${src_json_opentelemetry-cpp_recursive}/* $out/third_party/nlohmann-json
+    chmod u+w $out/third_party/opentelemetry-proto
+    cp -r ${src_opentelemetry-proto_recursive}/* $out/third_party/opentelemetry-proto
+    chmod u+w $out/third_party/opentracing-cpp
+    cp -r ${src_opentracing-cpp_recursive}/* $out/third_party/opentracing-cpp
+    chmod u+w $out/third_party/prometheus-cpp
+    cp -r ${src_prometheus-cpp_recursive}/* $out/third_party/prometheus-cpp
+    chmod u+w $out/tools/vcpkg
+    cp -r ${src_vcpkg_recursive}/* $out/tools/vcpkg
+  '';
+  src_opentelemetry-proto_recursive = src_opentelemetry-proto;
+  src_opentracing-cpp_recursive = src_opentracing-cpp;
+  src_PeachPy_recursive = src_PeachPy;
+  src_pfs_recursive = src_pfs;
+  src_pocketfft_recursive = src_pocketfft;
+  src_prometheus-cpp_recursive = runCommand "prometheus-cpp" { } ''
+    cp -r ${src_prometheus-cpp} $out
+    chmod u+w $out/3rdparty/civetweb
+    cp -r ${src_civetweb_recursive}/* $out/3rdparty/civetweb
+    chmod u+w $out/3rdparty/googletest
+    cp -r ${src_googletest_prometheus-cpp_recursive}/* $out/3rdparty/googletest
+  '';
+  src_protobuf_recursive = runCommand "protobuf" { } ''
+    cp -r ${src_protobuf} $out
+    chmod u+w $out/third_party/benchmark
+    cp -r ${src_benchmark_protobuf_recursive}/* $out/third_party/benchmark
+    chmod u+w $out/third_party/googletest
+    cp -r ${src_googletest_protobuf_recursive}/* $out/third_party/googletest
+  '';
+  src_psimd_recursive = src_psimd;
+  src_pthreadpool_recursive = src_pthreadpool;
+  src_pybind11_recursive = src_pybind11;
+  src_pybind11_onnx_recursive = src_pybind11_onnx;
+  src_pybind11_tensorpipe_recursive = runCommand "pybind11_tensorpipe" { } ''
+    cp -r ${src_pybind11_tensorpipe} $out
+    chmod u+w $out/tools/clang
+    cp -r ${src_clang-cindex-python3_recursive}/* $out/tools/clang
+  '';
+  src_pytorch_recursive = runCommand "pytorch" { } ''
+    cp -r ${src_pytorch} $out
+    chmod u+w $out/android/libs/fbjni
+    cp -r ${src_fbjni_recursive}/* $out/android/libs/fbjni
+    chmod u+w $out/third_party/benchmark
+    cp -r ${src_benchmark_recursive}/* $out/third_party/benchmark
+    chmod u+w $out/third_party/composable_kernel
+    cp -r ${src_composable_kernel_recursive}/* $out/third_party/composable_kernel
+    chmod u+w $out/third_party/cpp-httplib
+    cp -r ${src_cpp-httplib_recursive}/* $out/third_party/cpp-httplib
+    chmod u+w $out/third_party/cpuinfo
+    cp -r ${src_cpuinfo_recursive}/* $out/third_party/cpuinfo
+    chmod u+w $out/third_party/cudnn_frontend
+    cp -r ${src_cudnn-frontend_recursive}/* $out/third_party/cudnn_frontend
+    chmod u+w $out/third_party/cutlass
+    cp -r ${src_cutlass_recursive}/* $out/third_party/cutlass
+    chmod u+w $out/third_party/eigen
+    cp -r ${src_eigen_recursive}/* $out/third_party/eigen
+    chmod u+w $out/third_party/fbgemm
+    cp -r ${src_fbgemm_recursive}/* $out/third_party/fbgemm
+    chmod u+w $out/third_party/flatbuffers
+    cp -r ${src_flatbuffers_recursive}/* $out/third_party/flatbuffers
+    chmod u+w $out/third_party/fmt
+    cp -r ${src_fmt_recursive}/* $out/third_party/fmt
+    chmod u+w $out/third_party/FP16
+    cp -r ${src_FP16_recursive}/* $out/third_party/FP16
+    chmod u+w $out/third_party/FXdiv
+    cp -r ${src_FXdiv_recursive}/* $out/third_party/FXdiv
+    chmod u+w $out/third_party/gemmlowp/gemmlowp
+    cp -r ${src_gemmlowp_recursive}/* $out/third_party/gemmlowp/gemmlowp
+    chmod u+w $out/third_party/gloo
+    cp -r ${src_gloo_recursive}/* $out/third_party/gloo
+    chmod u+w $out/third_party/googletest
+    cp -r ${src_googletest_recursive}/* $out/third_party/googletest
+    chmod u+w $out/third_party/ideep
+    cp -r ${src_ideep_recursive}/* $out/third_party/ideep
+    chmod u+w $out/third_party/ittapi
+    cp -r ${src_ittapi_recursive}/* $out/third_party/ittapi
+    chmod u+w $out/third_party/kineto
+    cp -r ${src_kineto_recursive}/* $out/third_party/kineto
+    chmod u+w $out/third_party/mimalloc
+    cp -r ${src_mimalloc_recursive}/* $out/third_party/mimalloc
+    chmod u+w $out/third_party/nccl/nccl
+    cp -r ${src_nccl_recursive}/* $out/third_party/nccl/nccl
+    chmod u+w $out/third_party/nlohmann
+    cp -r ${src_json_recursive}/* $out/third_party/nlohmann
+    chmod u+w $out/third_party/NNPACK
+    cp -r ${src_NNPACK_recursive}/* $out/third_party/NNPACK
+    chmod u+w $out/third_party/NVTX
+    cp -r ${src_NVTX_recursive}/* $out/third_party/NVTX
+    chmod u+w $out/third_party/onnx
+    cp -r ${src_onnx_recursive}/* $out/third_party/onnx
+    chmod u+w $out/third_party/opentelemetry-cpp
+    cp -r ${src_opentelemetry-cpp_recursive}/* $out/third_party/opentelemetry-cpp
+    chmod u+w $out/third_party/pocketfft
+    cp -r ${src_pocketfft_recursive}/* $out/third_party/pocketfft
+    chmod u+w $out/third_party/protobuf
+    cp -r ${src_protobuf_recursive}/* $out/third_party/protobuf
+    chmod u+w $out/third_party/psimd
+    cp -r ${src_psimd_recursive}/* $out/third_party/psimd
+    chmod u+w $out/third_party/pthreadpool
+    cp -r ${src_pthreadpool_recursive}/* $out/third_party/pthreadpool
+    chmod u+w $out/third_party/pybind11
+    cp -r ${src_pybind11_recursive}/* $out/third_party/pybind11
+    chmod u+w $out/third_party/python-peachpy
+    cp -r ${src_PeachPy_recursive}/* $out/third_party/python-peachpy
+    chmod u+w $out/third_party/sleef
+    cp -r ${src_sleef_recursive}/* $out/third_party/sleef
+    chmod u+w $out/third_party/tensorpipe
+    cp -r ${src_tensorpipe_recursive}/* $out/third_party/tensorpipe
+    chmod u+w $out/third_party/VulkanMemoryAllocator
+    cp -r ${src_VulkanMemoryAllocator_recursive}/* $out/third_party/VulkanMemoryAllocator
+    chmod u+w $out/third_party/XNNPACK
+    cp -r ${src_XNNPACK_recursive}/* $out/third_party/XNNPACK
+  '';
+  src_sleef_recursive = src_sleef;
+  src_tensorpipe_recursive = runCommand "tensorpipe" { } ''
+    cp -r ${src_tensorpipe} $out
+    chmod u+w $out/third_party/googletest
+    cp -r ${src_googletest_tensorpipe_recursive}/* $out/third_party/googletest
+    chmod u+w $out/third_party/libnop
+    cp -r ${src_libnop_recursive}/* $out/third_party/libnop
+    chmod u+w $out/third_party/libuv
+    cp -r ${src_libuv_recursive}/* $out/third_party/libuv
+    chmod u+w $out/third_party/pybind11
+    cp -r ${src_pybind11_tensorpipe_recursive}/* $out/third_party/pybind11
+  '';
+  src_vcpkg_recursive = src_vcpkg;
+  src_VulkanMemoryAllocator_recursive = src_VulkanMemoryAllocator;
+  src_XNNPACK_recursive = src_XNNPACK;
+}).src_pytorch_recursive
+# Update using: unroll-src [version]
diff --git a/pkgs/development/python-modules/torch/source/xnnpack-bfloat16.patch b/pkgs/development/python-modules/torch/source/xnnpack-bfloat16.patch
new file mode 100644
index 000000000000..7788b7723c9d
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/xnnpack-bfloat16.patch
@@ -0,0 +1,21 @@
+diff --git a/third_party/XNNPACK/src/reference/unary-elementwise.cc b/third_party/XNNPACK/src/reference/unary-elementwise.cc
+index bd95ded6c..da892d8be 100644
+--- a/third_party/XNNPACK/src/reference/unary-elementwise.cc
++++ b/third_party/XNNPACK/src/reference/unary-elementwise.cc
+@@ -127,6 +127,16 @@ struct ConvertOp {
+   }
+ };
+ 
++#ifdef XNN_HAVE_FLOAT16
++template <>
++struct ConvertOp<xnn_bfloat16, _Float16> {
++  explicit ConvertOp(const xnn_unary_uparams*) {}
++  _Float16 operator()(xnn_bfloat16 x) const {
++    return static_cast<_Float16>(static_cast<float>(x));
++  }
++};
++#endif
++
+ template <typename TIn, typename TOut>
+ const xnn_unary_elementwise_config* get_convert_config(
+     std::true_type /*input_quantized*/, std::true_type /*output_quantized*/) {
diff --git a/pkgs/development/python-modules/torch/src.nix b/pkgs/development/python-modules/torch/src.nix
deleted file mode 100644
index 24c39ff9e375..000000000000
--- a/pkgs/development/python-modules/torch/src.nix
+++ /dev/null
@@ -1,690 +0,0 @@
-{
-  version,
-  fetchFromGitLab,
-  fetchFromGitHub,
-  runCommand,
-}:
-assert version == "2.6.0";
-(rec {
-  src_asmjit = fetchFromGitHub {
-    owner = "asmjit";
-    repo = "asmjit";
-    rev = "d3fbf7c9bc7c1d1365a94a45614b91c5a3706b81";
-    hash = "sha256-0Wv9dxrh9GfajTFb+NpguqqSWH0mqJAj03bxFVJbft8=";
-  };
-  src_benchmark = fetchFromGitHub {
-    owner = "google";
-    repo = "benchmark";
-    rev = "0d98dba29d66e93259db7daa53a9327df767a415";
-    hash = "sha256-yUiFxi80FWBmTZgqmqTMf9oqcBeg3o4I4vKd4djyRWY=";
-  };
-  src_benchmark_opentelemetry-cpp = fetchFromGitHub {
-    owner = "google";
-    repo = "benchmark";
-    rev = "d572f4777349d43653b21d6c2fc63020ab326db2";
-    hash = "sha256-gg3g/0Ki29FnGqKv9lDTs5oA9NjH23qQ+hTdVtSU+zo=";
-  };
-  src_benchmark_protobuf = fetchFromGitHub {
-    owner = "google";
-    repo = "benchmark";
-    rev = "5b7683f49e1e9223cf9927b24f6fd3d6bd82e3f8";
-    hash = "sha256-iFRgjLkftuszAqBnmS9GXU8BwYnabmwMAQyw19sfjb4=";
-  };
-  src_civetweb = fetchFromGitHub {
-    owner = "civetweb";
-    repo = "civetweb";
-    rev = "eefb26f82b233268fc98577d265352720d477ba4";
-    hash = "sha256-Qh6BGPk7a01YzCeX42+Og9M+fjXRs7kzNUCyT4mYab4=";
-  };
-  src_clang-cindex-python3 = fetchFromGitHub {
-    owner = "wjakob";
-    repo = "clang-cindex-python3";
-    rev = "6a00cbc4a9b8e68b71caf7f774b3f9c753ae84d5";
-    hash = "sha256-IDUIuAvgCzWaHoTJUZrH15bqoVcP8bZk+Gs1Ae6/CpY=";
-  };
-  src_composable_kernel = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "composable_kernel";
-    rev = "50ee4267e27b875d149e642f4cebd47be1dc3b57";
-    hash = "sha256-COkyf+FZzX6OdOPCHkP2bXsVvSXK9UR9s7RHWRtIXUE=";
-  };
-  src_cpp-httplib = fetchFromGitHub {
-    owner = "yhirose";
-    repo = "cpp-httplib";
-    rev = "3b6597bba913d51161383657829b7e644e59c006";
-    hash = "sha256-dd9NckF1mGhQOyV1LO07QyP51l1kSpYQOH0GkG4v2eE=";
-  };
-  src_cpr = fetchFromGitHub {
-    owner = "libcpr";
-    repo = "cpr";
-    rev = "871ed52d350214a034f6ef8a3b8f51c5ce1bd400";
-    hash = "sha256-TxoDCIa7pS+nfI8hNiGIRQKpYNrKSd1yCXPfVXPcRW8=";
-  };
-  src_cpuinfo = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "cpuinfo";
-    rev = "1e83a2fdd3102f65c6f1fb602c1b320486218a99";
-    hash = "sha256-28cFACca+NYE8oKlP5aWXNCLeEjhWqJ6gRnFI+VxDvg=";
-  };
-  src_cpuinfo_fbgemm = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "cpuinfo";
-    rev = "ed8b86a253800bafdb7b25c5c399f91bff9cb1f3";
-    hash = "sha256-YRqBU83AjxbSE5zquhi4iIiJna/qFWA0jo2GBifqzi8=";
-  };
-  src_cudnn-frontend = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "cudnn-frontend";
-    rev = "936021bfed8c91dc416af1588b2c4eca631a9e45";
-    hash = "sha256-hKqIWGxVco1qkKxDZjc+pUisIcYJwFjZobJZg1WgDvY=";
-  };
-  src_cutlass = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "cutlass";
-    rev = "bbe579a9e3beb6ea6626d9227ec32d0dae119a49";
-    hash = "sha256-81O80F3MMOn22N9UaXLU6/9DTVWenYvKhLTHoxw8EEU=";
-  };
-  src_cutlass_fbgemm = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "cutlass";
-    rev = "fc9ebc645b63f3a6bc80aaefde5c063fb72110d6";
-    hash = "sha256-e2SwXNNwjl/1fV64b+mOJvwGDYeO1LFcqZGbNten37U=";
-  };
-  src_DCGM = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "DCGM";
-    rev = "ffde4e54bc7249a6039a5e6b45b395141e1217f9";
-    hash = "sha256-jlnq25byEep7wRF3luOIGaiaYjqSVaTBx02N6gE/ox8=";
-  };
-  src_dynolog = fetchFromGitHub {
-    owner = "facebookincubator";
-    repo = "dynolog";
-    rev = "7d04a0053a845370ae06ce317a22a48e9edcc74e";
-    hash = "sha256-Je6wAz+uJ/AiAnSZVQ4+pGajZ8DymS0qI9ekB8fGYOo=";
-  };
-  src_eigen = fetchFromGitLab {
-    domain = "gitlab.com";
-    owner = "libeigen";
-    repo = "eigen";
-    rev = "3147391d946bb4b6c68edd901f2add6ac1f31f8c";
-    hash = "sha256-1/4xMetKMDOgZgzz3WMxfHUEpmdAm52RqZvz6i0mLEw=";
-  };
-  src_fbgemm = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "fbgemm";
-    rev = "dbc3157bf256f1339b3fa1fef2be89ac4078be0e";
-    hash = "sha256-PJiFtLnPA6IgxZ2sXIcyyjFRGtb+sG5y2hiWEwFuBOU=";
-  };
-  src_fbjni = fetchFromGitHub {
-    owner = "facebookincubator";
-    repo = "fbjni";
-    rev = "7e1e1fe3858c63c251c637ae41a20de425dde96f";
-    hash = "sha256-PsgUHtCE3dNR2QdUnRjrXb0ZKZNGwFkA8RWYkZEklEY=";
-  };
-  src_flatbuffers = fetchFromGitHub {
-    owner = "google";
-    repo = "flatbuffers";
-    rev = "01834de25e4bf3975a9a00e816292b1ad0fe184b";
-    hash = "sha256-h0lF7jf1cDVVyqhUCi7D0NoZ3b4X/vWXsFplND80lGs=";
-  };
-  src_fmt = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    rev = "0c9fce2ffefecfdce794e1859584e25877b7b592";
-    hash = "sha256-IKNt4xUoVi750zBti5iJJcCk3zivTt7nU12RIf8pM+0=";
-  };
-  src_fmt_dynolog = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    rev = "cd4af11efc9c622896a3e4cb599fa28668ca3d05";
-    hash = "sha256-Ks3UG3V0Pz6qkKYFhy71ZYlZ9CPijO6GBrfMqX5zAp8=";
-  };
-  src_fmt_kineto = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    rev = "0041a40c1350ba702d475b9c4ad62da77caea164";
-    hash = "sha256-PtzSB2mekUT7bjhXC/+F5UpSUvcdIkXTWnIz+jkAUuU=";
-  };
-  src_FP16 = fetchFromGitHub {
-    owner = "Maratyszcza";
-    repo = "FP16";
-    rev = "4dfe081cf6bcd15db339cf2680b9281b8451eeb3";
-    hash = "sha256-B27LtVnL52niaFgPW0pp5Uulub/Q3NvtSDkJNahrSBk=";
-  };
-  src_FXdiv = fetchFromGitHub {
-    owner = "Maratyszcza";
-    repo = "FXdiv";
-    rev = "b408327ac2a15ec3e43352421954f5b1967701d1";
-    hash = "sha256-BEjscsejYVhRxDAmah5DT3+bglp8G5wUTTYL7+HjWds=";
-  };
-  src_gemmlowp = fetchFromGitHub {
-    owner = "google";
-    repo = "gemmlowp";
-    rev = "3fb5c176c17c765a3492cd2f0321b0dab712f350";
-    hash = "sha256-G3PAf9j7Tb4dUoaV9Tmxkkfu3v+w0uFbZ+MWS68tlRw=";
-  };
-  src_gflags = fetchFromGitHub {
-    owner = "gflags";
-    repo = "gflags";
-    rev = "e171aa2d15ed9eb17054558e0b3a6a413bb01067";
-    hash = "sha256-4NLd/p72H7ZiFCCVjTfM/rDvZ8CVPMxYpnJ2O1od8ZA=";
-  };
-  src_gflags_gflags = fetchFromGitHub {
-    owner = "gflags";
-    repo = "gflags";
-    rev = "8411df715cf522606e3b1aca386ddfc0b63d34b4";
-    hash = "sha256-Bb4g64u5a0QRWwDl1ryNXmht6NKFWPW9bAF07yYRJ6I=";
-  };
-  src_glog = fetchFromGitHub {
-    owner = "google";
-    repo = "glog";
-    rev = "b33e3bad4c46c8a6345525fd822af355e5ef9446";
-    hash = "sha256-xqRp9vaauBkKz2CXbh/Z4TWqhaUtqfbsSlbYZR/kW9s=";
-  };
-  src_gloo = fetchFromGitHub {
-    owner = "facebookincubator";
-    repo = "gloo";
-    rev = "5354032ea08eadd7fc4456477f7f7c6308818509";
-    hash = "sha256-JMLtxyQz7jechJ5DmMq0guOfL9leI6khdI9g/5Ckgfc=";
-  };
-  src_googletest = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "b514bdc898e2951020cbdca1304b75f5950d1f59";
-    hash = "sha256-1OJ2SeSscRBNr7zZ/a8bJGIqAnhkg45re0j3DtPfcXM=";
-  };
-  src_googletest_dynolog = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "58d77fa8070e8cec2dc1ed015d66b454c8d78850";
-    hash = "sha256-W+OxRTVtemt2esw4P7IyGWXOonUN5ZuscjvzqkYvZbM=";
-  };
-  src_googletest_fbgemm = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "cbf019de22c8dd37b2108da35b2748fd702d1796";
-    hash = "sha256-G6NihPly7czG2NOX66kFfcf5ya+XRrUWt4SP1Y9JPzs=";
-  };
-  src_googletest_kineto = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "7aca84427f224eeed3144123d5230d5871e93347";
-    hash = "sha256-ML144v86Kb9KSyxpqn8+XdKeU8r53PiMyh2ZzNYDyZU=";
-  };
-  src_googletest_opentelemetry-cpp = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "b796f7d44681514f58a683a3a71ff17c94edb0c1";
-    hash = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
-  };
-  src_googletest_prometheus-cpp = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "e2239ee6043f73722e7aa812a459f54a28552929";
-    hash = "sha256-SjlJxushfry13RGA7BCjYC9oZqV4z6x8dOiHfl/wpF0=";
-  };
-  src_googletest_protobuf = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "5ec7f0c4a113e2f18ac2c6cc7df51ad6afc24081";
-    hash = "sha256-Zh7t6kOabEZxIuTwREerNSgbZLPnGWv78h0wQQAIuT4=";
-  };
-  src_googletest_tensorpipe = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "aee0f9d9b5b87796ee8a0ab26b7587ec30e8858e";
-    hash = "sha256-L2HR+QTQmagk92JiuW3TRx47so33xQvewdeYL1ipUPs=";
-  };
-  src_GSL = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "GSL";
-    rev = "6f4529395c5b7c2d661812257cd6780c67e54afa";
-    hash = "sha256-sNTDH1ohz+rcnBvA5KkarHKdRMQPW0c2LeSVPdEYx6Q=";
-  };
-  src_hipify_torch = fetchFromGitHub {
-    owner = "ROCmSoftwarePlatform";
-    repo = "hipify_torch";
-    rev = "23f53b025b466d8ec3c45d52290d3442f7fbe6b1";
-    hash = "sha256-ohbGKy0sxa5pQy9EwsZk2UWmjveCZaJu/PEK2MLbjII=";
-  };
-  src_ideep = fetchFromGitHub {
-    owner = "intel";
-    repo = "ideep";
-    rev = "c7ccd5bdbe5434ba156f4e856dcef0601637334b";
-    hash = "sha256-/u3wJQl49tBw/QNVDBXL+eNSRCuvltso7g1+siIhlXM=";
-  };
-  src_ittapi = fetchFromGitHub {
-    owner = "intel";
-    repo = "ittapi";
-    rev = "5b8a7d7422611c3a0d799fb5fc5dd4abfae35b42";
-    hash = "sha256-VxJky2TF3RcIMqjNaAK/mvpC0afkwpAsY0cD6Ergkls=";
-  };
-  src_json = fetchFromGitHub {
-    owner = "nlohmann";
-    repo = "json";
-    rev = "87cda1d6646592ac5866dc703c8e1839046a6806";
-    hash = "sha256-lXYJGWwLyQPqvxnDRWoDLXdjiD81r1eNHi7vRdbIuJ0=";
-  };
-  src_json_dynolog = fetchFromGitHub {
-    owner = "nlohmann";
-    repo = "json";
-    rev = "4f8fba14066156b73f1189a2b8bd568bde5284c5";
-    hash = "sha256-DTsZrdB9GcaNkx7ZKxcgCA3A9ShM5icSF0xyGguJNbk=";
-  };
-  src_json_opentelemetry-cpp = fetchFromGitHub {
-    owner = "nlohmann";
-    repo = "json";
-    rev = "bc889afb4c5bf1c0d8ee29ef35eaaf4c8bef8a5d";
-    hash = "sha256-SUdhIV7tjtacf5DkoWk9cnkfyMlrkg8ZU7XnPZd22Tw=";
-  };
-  src_kineto = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "kineto";
-    rev = "338140f58a28d599da3434ced4fd2d75dd1a213d";
-    hash = "sha256-ydHUYB2m7dbbqBtLordZUCraewU0Q4m/ohBXNKtqHnw=";
-  };
-  src_libnop = fetchFromGitHub {
-    owner = "google";
-    repo = "libnop";
-    rev = "910b55815be16109f04f4180e9adee14fb4ce281";
-    hash = "sha256-AsPZt+ylfdGpytQ1RoQljKeXE2uGkGONCaWzLK2sZhA=";
-  };
-  src_libuv = fetchFromGitHub {
-    owner = "libuv";
-    repo = "libuv";
-    rev = "1dff88e5161cba5c59276d2070d2e304e4dcb242";
-    hash = "sha256-i6AYD1Ony0L2+3yWK6bxOfwoZEvd9qCg33QSqA7bRXI=";
-  };
-  src_mimalloc = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "mimalloc";
-    rev = "b66e3214d8a104669c2ec05ae91ebc26a8f5ab78";
-    hash = "sha256-uwuqln08Hx1d2l7GNn8/8hzOA1Pmzob5g17XgFb+blg=";
-  };
-  src_mkl-dnn = fetchFromGitHub {
-    owner = "intel";
-    repo = "mkl-dnn";
-    rev = "66f0cb9eb66affd2da3bf5f8d897376f04aae6af";
-    hash = "sha256-/ERkk6bgGEKoJEVdnBxMFEzB8pii71t3zQZNtyg+TdQ=";
-  };
-  src_nccl = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "nccl";
-    rev = "ab2b89c4c339bd7f816fbc114a4b05d386b66290";
-    hash = "sha256-IF2tILwW8XnzSmfn7N1CO7jXL95gUp02guIW5n1eaig=";
-  };
-  src_NNPACK = fetchFromGitHub {
-    owner = "Maratyszcza";
-    repo = "NNPACK";
-    rev = "c07e3a0400713d546e0dea2d5466dd22ea389c73";
-    hash = "sha256-GzF53u1ELtmEH3WbBzGBemlQhjj3EIKB+37wMtSYE2g=";
-  };
-  src_NVTX = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "NVTX";
-    rev = "e170594ac7cf1dac584da473d4ca9301087090c1";
-    hash = "sha256-n34BPxRnAW301ba1lXqSlGh7jaPqNjpp45GnJ+yDapI=";
-  };
-  src_onnx = fetchFromGitHub {
-    owner = "onnx";
-    repo = "onnx";
-    rev = "b8baa8446686496da4cc8fda09f2b6fe65c2a02c";
-    hash = "sha256-9oORW0YlQ6SphqfbjcYb0dTlHc+1gzy9quH/Lj6By8Q=";
-  };
-  src_opentelemetry-cpp = fetchFromGitHub {
-    owner = "open-telemetry";
-    repo = "opentelemetry-cpp";
-    rev = "a799f4aed9c94b765dcdaabaeab7d5e7e2310878";
-    hash = "sha256-jLRUpB9aDvxsc7B42b08vN2rygN/ycgOyt78i2Hms0Q=";
-  };
-  src_opentelemetry-proto = fetchFromGitHub {
-    owner = "open-telemetry";
-    repo = "opentelemetry-proto";
-    rev = "4ca4f0335c63cda7ab31ea7ed70d6553aee14dce";
-    hash = "sha256-A14YrqvBAEBBPzvxcNVY2sJok+54/mHKNQPRaf9QLzs=";
-  };
-  src_opentracing-cpp = fetchFromGitHub {
-    owner = "opentracing";
-    repo = "opentracing-cpp";
-    rev = "06b57f48ded1fa3bdd3d4346f6ef29e40e08eaf5";
-    hash = "sha256-XlQi26ynXKDwA86DwsDw+hhKR8bcdnrtFH1CpAzVlLs=";
-  };
-  src_PeachPy = fetchFromGitHub {
-    owner = "malfet";
-    repo = "PeachPy";
-    rev = "f45429b087dd7d5bc78bb40dc7cf06425c252d67";
-    hash = "sha256-eyhfnOOZPtsJwjkF6ybv3F77fyjaV6wzgu+LxadZVw0=";
-  };
-  src_pfs = fetchFromGitHub {
-    owner = "dtrugman";
-    repo = "pfs";
-    rev = "f68a2fa8ea36c783bdd760371411fcb495aa3150";
-    hash = "sha256-VB7/7hi4vZKgpjpgir+CyWIMwoNLHGRIXPJvVOn8Pq4=";
-  };
-  src_pocketfft = fetchFromGitHub {
-    owner = "mreineck";
-    repo = "pocketfft";
-    rev = "9d3ab05a7fffbc71a492bc6a17be034e83e8f0fe";
-    hash = "sha256-RSbimayr8Np7YP0aUo1MNusFmhi9jjDfgGXbiISR+/8=";
-  };
-  src_prometheus-cpp = fetchFromGitHub {
-    owner = "jupp0r";
-    repo = "prometheus-cpp";
-    rev = "c9ffcdda9086ffd9e1283ea7a0276d831f3c8a8d";
-    hash = "sha256-qx6oBxd0YrUyFq+7ArnKBqOwrl5X8RS9nErhRDUJ7+8=";
-  };
-  src_protobuf = fetchFromGitHub {
-    owner = "protocolbuffers";
-    repo = "protobuf";
-    rev = "d1eca4e4b421cd2997495c4b4e65cea6be4e9b8a";
-    hash = "sha256-InCW/Sb4E7dQeg3VHgpCtm91qqfh0Qpmu4ZzKffacOQ=";
-  };
-  src_psimd = fetchFromGitHub {
-    owner = "Maratyszcza";
-    repo = "psimd";
-    rev = "072586a71b55b7f8c584153d223e95687148a900";
-    hash = "sha256-lV+VZi2b4SQlRYrhKx9Dxc6HlDEFz3newvcBjTekupo=";
-  };
-  src_pthreadpool = fetchFromGitHub {
-    owner = "google";
-    repo = "pthreadpool";
-    rev = "b92447772365661680f486e39a91dfe6675adafc";
-    hash = "sha256-lRY+5sYv/KOuVngsrODRa4/yj1CDmZBW2HuKEbjsY+0=";
-  };
-  src_pybind11 = fetchFromGitHub {
-    owner = "pybind";
-    repo = "pybind11";
-    rev = "a2e59f0e7065404b44dfe92a28aca47ba1378dc4";
-    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
-  };
-  src_pybind11_onnx = fetchFromGitHub {
-    owner = "pybind";
-    repo = "pybind11";
-    rev = "3e9dfa2866941655c56877882565e7577de6fc7b";
-    hash = "sha256-DVkI5NxM5uME9m3PFYVpJOOa2j+yjL6AJn76fCTv2nE=";
-  };
-  src_pybind11_tensorpipe = fetchFromGitHub {
-    owner = "pybind";
-    repo = "pybind11";
-    rev = "a23996fce38ff6ccfbcdc09f1e63f2c4be5ea2ef";
-    hash = "sha256-3TALLHJAeWCSf88oBgLyyUoI/HyWGasAcAy4fGOQt04=";
-  };
-  src_pytorch = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "pytorch";
-    rev = "v2.6.0";
-    hash = "sha256-X58OPtnPplEFtzOrQzyYRwdTmaoWEOGWWF5v6y+vaWo=";
-  };
-  src_sleef = fetchFromGitHub {
-    owner = "shibatch";
-    repo = "sleef";
-    rev = "60e76d2bce17d278b439d9da17177c8f957a9e9b";
-    hash = "sha256-JfARLkdt4je8ll+oqPGJqzUCQbsXoJ0bbX3jf0aHd0o=";
-  };
-  src_tensorpipe = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "tensorpipe";
-    rev = "52791a2fd214b2a9dc5759d36725909c1daa7f2e";
-    hash = "sha256-i+CtjNFPDUzFCPxP0//jMLJDrQoorg0On9NfoVaMUxI=";
-  };
-  src_vcpkg = fetchFromGitHub {
-    owner = "Microsoft";
-    repo = "vcpkg";
-    rev = "8eb57355a4ffb410a2e94c07b4dca2dffbee8e50";
-    hash = "sha256-u+4vyOphnowoaZgfkCbzF7Q4tuz2GN1bHylaKw352Lc=";
-  };
-  src_VulkanMemoryAllocator = fetchFromGitHub {
-    owner = "GPUOpen-LibrariesAndSDKs";
-    repo = "VulkanMemoryAllocator";
-    rev = "a6bfc237255a6bac1513f7c1ebde6d8aed6b5191";
-    hash = "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I=";
-  };
-  src_XNNPACK = fetchFromGitHub {
-    owner = "google";
-    repo = "XNNPACK";
-    rev = "4ea82e595b36106653175dcb04b2aa532660d0d8";
-    hash = "sha256-5IubxhCW5E6xzrOLfJzWPrPeftaxXApTx09p6B3NPgo=";
-  };
-  src_asmjit_recursive = src_asmjit;
-  src_benchmark_recursive = src_benchmark;
-  src_benchmark_opentelemetry-cpp_recursive = src_benchmark_opentelemetry-cpp;
-  src_benchmark_protobuf_recursive = src_benchmark_protobuf;
-  src_civetweb_recursive = src_civetweb;
-  src_clang-cindex-python3_recursive = src_clang-cindex-python3;
-  src_composable_kernel_recursive = src_composable_kernel;
-  src_cpp-httplib_recursive = src_cpp-httplib;
-  src_cpr_recursive = src_cpr;
-  src_cpuinfo_recursive = src_cpuinfo;
-  src_cpuinfo_fbgemm_recursive = src_cpuinfo_fbgemm;
-  src_cudnn-frontend_recursive = src_cudnn-frontend;
-  src_cutlass_recursive = src_cutlass;
-  src_cutlass_fbgemm_recursive = src_cutlass_fbgemm;
-  src_DCGM_recursive = src_DCGM;
-  src_dynolog_recursive = runCommand "dynolog" { } ''
-    cp -r ${src_dynolog} $out
-    chmod u+w $out/third_party/cpr
-    cp -r ${src_cpr_recursive}/* $out/third_party/cpr
-    chmod u+w $out/third_party/DCGM
-    cp -r ${src_DCGM_recursive}/* $out/third_party/DCGM
-    chmod u+w $out/third_party/fmt
-    cp -r ${src_fmt_dynolog_recursive}/* $out/third_party/fmt
-    chmod u+w $out/third_party/gflags
-    cp -r ${src_gflags_recursive}/* $out/third_party/gflags
-    chmod u+w $out/third_party/glog
-    cp -r ${src_glog_recursive}/* $out/third_party/glog
-    chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_dynolog_recursive}/* $out/third_party/googletest
-    chmod u+w $out/third_party/json
-    cp -r ${src_json_dynolog_recursive}/* $out/third_party/json
-    chmod u+w $out/third_party/pfs
-    cp -r ${src_pfs_recursive}/* $out/third_party/pfs
-  '';
-  src_eigen_recursive = src_eigen;
-  src_fbgemm_recursive = runCommand "fbgemm" { } ''
-    cp -r ${src_fbgemm} $out
-    chmod u+w $out/third_party/asmjit
-    cp -r ${src_asmjit_recursive}/* $out/third_party/asmjit
-    chmod u+w $out/third_party/cpuinfo
-    cp -r ${src_cpuinfo_fbgemm_recursive}/* $out/third_party/cpuinfo
-    chmod u+w $out/third_party/cutlass
-    cp -r ${src_cutlass_fbgemm_recursive}/* $out/third_party/cutlass
-    chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_fbgemm_recursive}/* $out/third_party/googletest
-    chmod u+w $out/third_party/hipify_torch
-    cp -r ${src_hipify_torch_recursive}/* $out/third_party/hipify_torch
-  '';
-  src_fbjni_recursive = src_fbjni;
-  src_flatbuffers_recursive = src_flatbuffers;
-  src_fmt_recursive = src_fmt;
-  src_fmt_dynolog_recursive = src_fmt_dynolog;
-  src_fmt_kineto_recursive = src_fmt_kineto;
-  src_FP16_recursive = src_FP16;
-  src_FXdiv_recursive = src_FXdiv;
-  src_gemmlowp_recursive = src_gemmlowp;
-  src_gflags_recursive = runCommand "gflags" { } ''
-    cp -r ${src_gflags} $out
-    chmod u+w $out/doc
-    cp -r ${src_gflags_gflags_recursive}/* $out/doc
-  '';
-  src_gflags_gflags_recursive = src_gflags_gflags;
-  src_glog_recursive = src_glog;
-  src_gloo_recursive = src_gloo;
-  src_googletest_recursive = src_googletest;
-  src_googletest_dynolog_recursive = src_googletest_dynolog;
-  src_googletest_fbgemm_recursive = src_googletest_fbgemm;
-  src_googletest_kineto_recursive = src_googletest_kineto;
-  src_googletest_opentelemetry-cpp_recursive = src_googletest_opentelemetry-cpp;
-  src_googletest_prometheus-cpp_recursive = src_googletest_prometheus-cpp;
-  src_googletest_protobuf_recursive = src_googletest_protobuf;
-  src_googletest_tensorpipe_recursive = src_googletest_tensorpipe;
-  src_GSL_recursive = src_GSL;
-  src_hipify_torch_recursive = src_hipify_torch;
-  src_ideep_recursive = runCommand "ideep" { } ''
-    cp -r ${src_ideep} $out
-    chmod u+w $out/mkl-dnn
-    cp -r ${src_mkl-dnn_recursive}/* $out/mkl-dnn
-  '';
-  src_ittapi_recursive = src_ittapi;
-  src_json_recursive = src_json;
-  src_json_dynolog_recursive = src_json_dynolog;
-  src_json_opentelemetry-cpp_recursive = src_json_opentelemetry-cpp;
-  src_kineto_recursive = runCommand "kineto" { } ''
-    cp -r ${src_kineto} $out
-    chmod u+w $out/libkineto/third_party/dynolog
-    cp -r ${src_dynolog_recursive}/* $out/libkineto/third_party/dynolog
-    chmod u+w $out/libkineto/third_party/fmt
-    cp -r ${src_fmt_kineto_recursive}/* $out/libkineto/third_party/fmt
-    chmod u+w $out/libkineto/third_party/googletest
-    cp -r ${src_googletest_kineto_recursive}/* $out/libkineto/third_party/googletest
-  '';
-  src_libnop_recursive = src_libnop;
-  src_libuv_recursive = src_libuv;
-  src_mimalloc_recursive = src_mimalloc;
-  src_mkl-dnn_recursive = src_mkl-dnn;
-  src_nccl_recursive = src_nccl;
-  src_NNPACK_recursive = src_NNPACK;
-  src_NVTX_recursive = src_NVTX;
-  src_onnx_recursive = runCommand "onnx" { } ''
-    cp -r ${src_onnx} $out
-    chmod u+w $out/third_party/pybind11
-    cp -r ${src_pybind11_onnx_recursive}/* $out/third_party/pybind11
-  '';
-  src_opentelemetry-cpp_recursive = runCommand "opentelemetry-cpp" { } ''
-    cp -r ${src_opentelemetry-cpp} $out
-    chmod u+w $out/third_party/benchmark
-    cp -r ${src_benchmark_opentelemetry-cpp_recursive}/* $out/third_party/benchmark
-    chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_opentelemetry-cpp_recursive}/* $out/third_party/googletest
-    chmod u+w $out/third_party/ms-gsl
-    cp -r ${src_GSL_recursive}/* $out/third_party/ms-gsl
-    chmod u+w $out/third_party/nlohmann-json
-    cp -r ${src_json_opentelemetry-cpp_recursive}/* $out/third_party/nlohmann-json
-    chmod u+w $out/third_party/opentelemetry-proto
-    cp -r ${src_opentelemetry-proto_recursive}/* $out/third_party/opentelemetry-proto
-    chmod u+w $out/third_party/opentracing-cpp
-    cp -r ${src_opentracing-cpp_recursive}/* $out/third_party/opentracing-cpp
-    chmod u+w $out/third_party/prometheus-cpp
-    cp -r ${src_prometheus-cpp_recursive}/* $out/third_party/prometheus-cpp
-    chmod u+w $out/tools/vcpkg
-    cp -r ${src_vcpkg_recursive}/* $out/tools/vcpkg
-  '';
-  src_opentelemetry-proto_recursive = src_opentelemetry-proto;
-  src_opentracing-cpp_recursive = src_opentracing-cpp;
-  src_PeachPy_recursive = src_PeachPy;
-  src_pfs_recursive = src_pfs;
-  src_pocketfft_recursive = src_pocketfft;
-  src_prometheus-cpp_recursive = runCommand "prometheus-cpp" { } ''
-    cp -r ${src_prometheus-cpp} $out
-    chmod u+w $out/3rdparty/civetweb
-    cp -r ${src_civetweb_recursive}/* $out/3rdparty/civetweb
-    chmod u+w $out/3rdparty/googletest
-    cp -r ${src_googletest_prometheus-cpp_recursive}/* $out/3rdparty/googletest
-  '';
-  src_protobuf_recursive = runCommand "protobuf" { } ''
-    cp -r ${src_protobuf} $out
-    chmod u+w $out/third_party/benchmark
-    cp -r ${src_benchmark_protobuf_recursive}/* $out/third_party/benchmark
-    chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_protobuf_recursive}/* $out/third_party/googletest
-  '';
-  src_psimd_recursive = src_psimd;
-  src_pthreadpool_recursive = src_pthreadpool;
-  src_pybind11_recursive = src_pybind11;
-  src_pybind11_onnx_recursive = src_pybind11_onnx;
-  src_pybind11_tensorpipe_recursive = runCommand "pybind11_tensorpipe" { } ''
-    cp -r ${src_pybind11_tensorpipe} $out
-    chmod u+w $out/tools/clang
-    cp -r ${src_clang-cindex-python3_recursive}/* $out/tools/clang
-  '';
-  src_pytorch_recursive = runCommand "pytorch" { } ''
-    cp -r ${src_pytorch} $out
-    chmod u+w $out/android/libs/fbjni
-    cp -r ${src_fbjni_recursive}/* $out/android/libs/fbjni
-    chmod u+w $out/third_party/benchmark
-    cp -r ${src_benchmark_recursive}/* $out/third_party/benchmark
-    chmod u+w $out/third_party/composable_kernel
-    cp -r ${src_composable_kernel_recursive}/* $out/third_party/composable_kernel
-    chmod u+w $out/third_party/cpp-httplib
-    cp -r ${src_cpp-httplib_recursive}/* $out/third_party/cpp-httplib
-    chmod u+w $out/third_party/cpuinfo
-    cp -r ${src_cpuinfo_recursive}/* $out/third_party/cpuinfo
-    chmod u+w $out/third_party/cudnn_frontend
-    cp -r ${src_cudnn-frontend_recursive}/* $out/third_party/cudnn_frontend
-    chmod u+w $out/third_party/cutlass
-    cp -r ${src_cutlass_recursive}/* $out/third_party/cutlass
-    chmod u+w $out/third_party/eigen
-    cp -r ${src_eigen_recursive}/* $out/third_party/eigen
-    chmod u+w $out/third_party/fbgemm
-    cp -r ${src_fbgemm_recursive}/* $out/third_party/fbgemm
-    chmod u+w $out/third_party/flatbuffers
-    cp -r ${src_flatbuffers_recursive}/* $out/third_party/flatbuffers
-    chmod u+w $out/third_party/fmt
-    cp -r ${src_fmt_recursive}/* $out/third_party/fmt
-    chmod u+w $out/third_party/FP16
-    cp -r ${src_FP16_recursive}/* $out/third_party/FP16
-    chmod u+w $out/third_party/FXdiv
-    cp -r ${src_FXdiv_recursive}/* $out/third_party/FXdiv
-    chmod u+w $out/third_party/gemmlowp/gemmlowp
-    cp -r ${src_gemmlowp_recursive}/* $out/third_party/gemmlowp/gemmlowp
-    chmod u+w $out/third_party/gloo
-    cp -r ${src_gloo_recursive}/* $out/third_party/gloo
-    chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_recursive}/* $out/third_party/googletest
-    chmod u+w $out/third_party/ideep
-    cp -r ${src_ideep_recursive}/* $out/third_party/ideep
-    chmod u+w $out/third_party/ittapi
-    cp -r ${src_ittapi_recursive}/* $out/third_party/ittapi
-    chmod u+w $out/third_party/kineto
-    cp -r ${src_kineto_recursive}/* $out/third_party/kineto
-    chmod u+w $out/third_party/mimalloc
-    cp -r ${src_mimalloc_recursive}/* $out/third_party/mimalloc
-    chmod u+w $out/third_party/nccl/nccl
-    cp -r ${src_nccl_recursive}/* $out/third_party/nccl/nccl
-    chmod u+w $out/third_party/nlohmann
-    cp -r ${src_json_recursive}/* $out/third_party/nlohmann
-    chmod u+w $out/third_party/NNPACK
-    cp -r ${src_NNPACK_recursive}/* $out/third_party/NNPACK
-    chmod u+w $out/third_party/NVTX
-    cp -r ${src_NVTX_recursive}/* $out/third_party/NVTX
-    chmod u+w $out/third_party/onnx
-    cp -r ${src_onnx_recursive}/* $out/third_party/onnx
-    chmod u+w $out/third_party/opentelemetry-cpp
-    cp -r ${src_opentelemetry-cpp_recursive}/* $out/third_party/opentelemetry-cpp
-    chmod u+w $out/third_party/pocketfft
-    cp -r ${src_pocketfft_recursive}/* $out/third_party/pocketfft
-    chmod u+w $out/third_party/protobuf
-    cp -r ${src_protobuf_recursive}/* $out/third_party/protobuf
-    chmod u+w $out/third_party/psimd
-    cp -r ${src_psimd_recursive}/* $out/third_party/psimd
-    chmod u+w $out/third_party/pthreadpool
-    cp -r ${src_pthreadpool_recursive}/* $out/third_party/pthreadpool
-    chmod u+w $out/third_party/pybind11
-    cp -r ${src_pybind11_recursive}/* $out/third_party/pybind11
-    chmod u+w $out/third_party/python-peachpy
-    cp -r ${src_PeachPy_recursive}/* $out/third_party/python-peachpy
-    chmod u+w $out/third_party/sleef
-    cp -r ${src_sleef_recursive}/* $out/third_party/sleef
-    chmod u+w $out/third_party/tensorpipe
-    cp -r ${src_tensorpipe_recursive}/* $out/third_party/tensorpipe
-    chmod u+w $out/third_party/VulkanMemoryAllocator
-    cp -r ${src_VulkanMemoryAllocator_recursive}/* $out/third_party/VulkanMemoryAllocator
-    chmod u+w $out/third_party/XNNPACK
-    cp -r ${src_XNNPACK_recursive}/* $out/third_party/XNNPACK
-  '';
-  src_sleef_recursive = src_sleef;
-  src_tensorpipe_recursive = runCommand "tensorpipe" { } ''
-    cp -r ${src_tensorpipe} $out
-    chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_tensorpipe_recursive}/* $out/third_party/googletest
-    chmod u+w $out/third_party/libnop
-    cp -r ${src_libnop_recursive}/* $out/third_party/libnop
-    chmod u+w $out/third_party/libuv
-    cp -r ${src_libuv_recursive}/* $out/third_party/libuv
-    chmod u+w $out/third_party/pybind11
-    cp -r ${src_pybind11_tensorpipe_recursive}/* $out/third_party/pybind11
-  '';
-  src_vcpkg_recursive = src_vcpkg;
-  src_VulkanMemoryAllocator_recursive = src_VulkanMemoryAllocator;
-  src_XNNPACK_recursive = src_XNNPACK;
-}).src_pytorch_recursive
-# Update using: unroll-src [version]
diff --git a/pkgs/development/python-modules/torch/tests.nix b/pkgs/development/python-modules/torch/tests.nix
deleted file mode 100644
index e3f2ca44ba5a..000000000000
--- a/pkgs/development/python-modules/torch/tests.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ callPackage }:
-
-rec {
-  # To perform the runtime check use either
-  # `nix run .#python3Packages.torch.tests.tester-cudaAvailable` (outside the sandbox), or
-  # `nix build .#python3Packages.torch.tests.tester-cudaAvailable.gpuCheck` (in a relaxed sandbox)
-  tester-cudaAvailable = callPackage ./mk-runtime-check.nix {
-    feature = "cuda";
-    versionAttr = "cuda";
-    libraries = ps: [ ps.torchWithCuda ];
-  };
-  tester-rocmAvailable = callPackage ./mk-runtime-check.nix {
-    feature = "rocm";
-    versionAttr = "hip";
-    libraries = ps: [ ps.torchWithRocm ];
-  };
-
-  compileCpu = tester-compileCpu.gpuCheck;
-  tester-compileCpu = callPackage ./mk-torch-compile-check.nix {
-    feature = null;
-    libraries = ps: [ ps.torch ];
-  };
-  tester-compileCuda = callPackage ./mk-torch-compile-check.nix {
-    feature = "cuda";
-    libraries = ps: [ ps.torchWithCuda ];
-  };
-  tester-compileRocm = callPackage ./mk-torch-compile-check.nix {
-    feature = "rocm";
-    libraries = ps: [ ps.torchWithRocm ];
-  };
-}
diff --git a/pkgs/development/python-modules/torch/tests/default.nix b/pkgs/development/python-modules/torch/tests/default.nix
new file mode 100644
index 000000000000..e3f2ca44ba5a
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/default.nix
@@ -0,0 +1,31 @@
+{ callPackage }:
+
+rec {
+  # To perform the runtime check use either
+  # `nix run .#python3Packages.torch.tests.tester-cudaAvailable` (outside the sandbox), or
+  # `nix build .#python3Packages.torch.tests.tester-cudaAvailable.gpuCheck` (in a relaxed sandbox)
+  tester-cudaAvailable = callPackage ./mk-runtime-check.nix {
+    feature = "cuda";
+    versionAttr = "cuda";
+    libraries = ps: [ ps.torchWithCuda ];
+  };
+  tester-rocmAvailable = callPackage ./mk-runtime-check.nix {
+    feature = "rocm";
+    versionAttr = "hip";
+    libraries = ps: [ ps.torchWithRocm ];
+  };
+
+  compileCpu = tester-compileCpu.gpuCheck;
+  tester-compileCpu = callPackage ./mk-torch-compile-check.nix {
+    feature = null;
+    libraries = ps: [ ps.torch ];
+  };
+  tester-compileCuda = callPackage ./mk-torch-compile-check.nix {
+    feature = "cuda";
+    libraries = ps: [ ps.torchWithCuda ];
+  };
+  tester-compileRocm = callPackage ./mk-torch-compile-check.nix {
+    feature = "rocm";
+    libraries = ps: [ ps.torchWithRocm ];
+  };
+}
diff --git a/pkgs/development/python-modules/torch/tests/mk-runtime-check.nix b/pkgs/development/python-modules/torch/tests/mk-runtime-check.nix
new file mode 100644
index 000000000000..61180a19aaba
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/mk-runtime-check.nix
@@ -0,0 +1,20 @@
+{
+  cudaPackages,
+  feature,
+  libraries,
+  versionAttr,
+  pythonPackages,
+}:
+
+(cudaPackages.writeGpuTestPython.override { python3Packages = pythonPackages; })
+  {
+    inherit feature;
+    inherit libraries;
+    name = "${feature}Available";
+  }
+  ''
+    import torch
+    message = f"{torch.cuda.is_available()=} and {torch.version.${versionAttr}=}"
+    assert torch.cuda.is_available() and torch.version.${versionAttr}, message
+    print(message)
+  ''
diff --git a/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix b/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix
new file mode 100644
index 000000000000..268ed5297da9
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix
@@ -0,0 +1,38 @@
+{
+  cudaPackages,
+  feature ? null,
+  lib,
+  libraries,
+  name ? if feature == null then "torch-compile-cpu" else "torch-compile-${feature}",
+  pythonPackages,
+  stdenv,
+}:
+let
+  deviceStr = if feature == null then "" else '', device="cuda"'';
+in
+(cudaPackages.writeGpuTestPython.override { python3Packages = pythonPackages; })
+  {
+    inherit name feature libraries;
+    makeWrapperArgs = [
+      "--suffix"
+      "PATH"
+      ":"
+      "${lib.getBin stdenv.cc}/bin"
+    ];
+  }
+  ''
+    import torch
+
+
+    @torch.compile
+    def opt_foo2(x, y):
+        a = torch.sin(x)
+        b = torch.cos(y)
+        return a + b
+
+
+    print(
+      opt_foo2(
+        torch.randn(10, 10${deviceStr}),
+        torch.randn(10, 10${deviceStr})))
+  ''
diff --git a/pkgs/development/python-modules/torch/xnnpack-bfloat16.patch b/pkgs/development/python-modules/torch/xnnpack-bfloat16.patch
deleted file mode 100644
index 7788b7723c9d..000000000000
--- a/pkgs/development/python-modules/torch/xnnpack-bfloat16.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/third_party/XNNPACK/src/reference/unary-elementwise.cc b/third_party/XNNPACK/src/reference/unary-elementwise.cc
-index bd95ded6c..da892d8be 100644
---- a/third_party/XNNPACK/src/reference/unary-elementwise.cc
-+++ b/third_party/XNNPACK/src/reference/unary-elementwise.cc
-@@ -127,6 +127,16 @@ struct ConvertOp {
-   }
- };
- 
-+#ifdef XNN_HAVE_FLOAT16
-+template <>
-+struct ConvertOp<xnn_bfloat16, _Float16> {
-+  explicit ConvertOp(const xnn_unary_uparams*) {}
-+  _Float16 operator()(xnn_bfloat16 x) const {
-+    return static_cast<_Float16>(static_cast<float>(x));
-+  }
-+};
-+#endif
-+
- template <typename TIn, typename TOut>
- const xnn_unary_elementwise_config* get_convert_config(
-     std::true_type /*input_quantized*/, std::true_type /*output_quantized*/) {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b943ebc0219..8a72c051a393 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17429,11 +17429,11 @@ self: super: with self; {
 
   toptica-lasersdk = callPackage ../development/python-modules/toptica-lasersdk { };
 
-  torch = callPackage ../development/python-modules/torch { };
+  torch = callPackage ../development/python-modules/torch/source { };
 
   torch-audiomentations = callPackage ../development/python-modules/torch-audiomentations { };
 
-  torch-bin = callPackage ../development/python-modules/torch/bin.nix { triton = self.triton-bin; };
+  torch-bin = callPackage ../development/python-modules/torch/bin { triton = self.triton-bin; };
 
   torch-geometric = callPackage ../development/python-modules/torch-geometric { };
 
