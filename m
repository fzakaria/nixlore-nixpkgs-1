From: "Antoine Viallon" <antoine@lesviallon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whisper-cpp: convert to by-name
Date: Fri, 13 Dec 2024 21:51:13 +0000
Message-ID: <365033.patch.89de5a96e49a@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033/commits/89de5a96e49a85938c504b39ac756df207a287d2
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wh/whisper-cpp/download-models.patch      |  53 +++++
 pkgs/by-name/wh/whisper-cpp/package.nix       | 199 ++++++++++++++++++
 .../audio/openai-whisper-cpp/default.nix      | 199 ------------------
 .../openai-whisper-cpp/download-models.patch  |  53 -----
 pkgs/top-level/all-packages.nix               |  10 +-
 5 files changed, 256 insertions(+), 258 deletions(-)
 create mode 100644 pkgs/by-name/wh/whisper-cpp/download-models.patch
 create mode 100644 pkgs/by-name/wh/whisper-cpp/package.nix
 delete mode 100644 pkgs/tools/audio/openai-whisper-cpp/default.nix
 delete mode 100644 pkgs/tools/audio/openai-whisper-cpp/download-models.patch

diff --git a/pkgs/by-name/wh/whisper-cpp/download-models.patch b/pkgs/by-name/wh/whisper-cpp/download-models.patch
new file mode 100644
index 000000000000..7589c2ef36f8
--- /dev/null
+++ b/pkgs/by-name/wh/whisper-cpp/download-models.patch
@@ -0,0 +1,53 @@
+diff --git a/models/download-ggml-model.sh b/models/download-ggml-model.sh
+index 1f1075b..7476c8e 100755
+--- a/models/download-ggml-model.sh
++++ b/models/download-ggml-model.sh
+@@ -12,18 +12,6 @@ pfx="resolve/main/ggml"
+ BOLD="\033[1m"
+ RESET='\033[0m'
+ 
+-# get the path of this script
+-get_script_path() {
+-    if [ -x "$(command -v realpath)" ]; then
+-        dirname "$(realpath "$0")"
+-    else
+-        _ret="$(cd -- "$(dirname "$0")" >/dev/null 2>&1 || exit ; pwd -P)"
+-        echo "$_ret"
+-    fi
+-}
+-
+-models_path="${2:-$(get_script_path)}"
+-
+ # Whisper models
+ models="tiny
+ tiny.en
+@@ -64,8 +52,8 @@ list_models() {
+     printf "\n\n"
+ }
+ 
+-if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
+-    printf "Usage: %s <model> [models_path]\n" "$0"
++if [ "$#" -ne 1 ]; then
++    printf "Usage: %s <model>\n" "$0"
+     list_models
+     printf "___________________________________________________________\n"
+     printf "${BOLD}.en${RESET} = english-only ${BOLD}-q5_[01]${RESET} = quantized ${BOLD}-tdrz${RESET} = tinydiarize\n"
+@@ -94,8 +82,6 @@ echo "$model" | grep -q '^"tdrz"*$'
+ 
+ printf "Downloading ggml model %s from '%s' ...\n" "$model" "$src"
+ 
+-cd "$models_path" || exit
+-
+ if [ -f "ggml-$model.bin" ]; then
+     printf "Model %s already exists. Skipping download.\n" "$model"
+     exit 0
+@@ -116,7 +102,7 @@ if [ $? -ne 0 ]; then
+     exit 1
+ fi
+ 
+-printf "Done! Model '%s' saved in '%s/ggml-%s.bin'\n" "$model" "$models_path" "$model"
++printf "Done! Model '%s' saved in 'ggml-%s.bin'\n" "$model" "$model"
+ printf "You can now use it like this:\n\n"
+-printf "  $ ./main -m %s/ggml-%s.bin -f samples/jfk.wav\n" "$models_path" "$model"
++printf "  $ whisper-cpp -m ggml-%s.bin -f samples/jfk.wav\n" "$model"
+ printf "\n"
diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
new file mode 100644
index 000000000000..e8ddeb672a19
--- /dev/null
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -0,0 +1,199 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  apple-sdk_11,
+  ninja,
+  fetchFromGitHub,
+  SDL2,
+  wget,
+  which,
+  autoAddDriverRunpath,
+  makeWrapper,
+
+  metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
+  coreMLSupport ? stdenv.hostPlatform.isDarwin && false, # FIXME currently broken
+
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages ? { },
+
+  rocmSupport ? config.rocmSupport,
+  rocmPackages ? { },
+  rocmGpuTargets ? builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets,
+
+  vulkanSupport ? false,
+  shaderc,
+  vulkan-headers,
+  vulkan-loader,
+
+  withSDL ? true,
+}:
+
+assert metalSupport -> stdenv.hostPlatform.isDarwin;
+assert coreMLSupport -> stdenv.hostPlatform.isDarwin;
+
+let
+  # It's necessary to consistently use backendStdenv when building with CUDA support,
+  # otherwise we get libstdc++ errors downstream.
+  # cuda imposes an upper bound on the gcc version, e.g. the latest gcc compatible with cudaPackages_11 is gcc11
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  inherit (lib)
+    cmakeBool
+    cmakeFeature
+    optional
+    optionals
+    optionalString
+    forEach
+    ;
+
+  darwinBuildInputs = [ apple-sdk_11 ];
+
+  cudaBuildInputs = with cudaPackages; [
+    cuda_cccl # <nv/target>
+
+    # A temporary hack for reducing the closure size, remove once cudaPackages
+    # have stopped using lndir: https://github.com/NixOS/nixpkgs/issues/271792
+    cuda_cudart
+    libcublas
+  ];
+
+  rocmBuildInputs = with rocmPackages; [
+    clr
+    hipblas
+    rocblas
+  ];
+
+  vulkanBuildInputs = [
+    shaderc
+    vulkan-headers
+    vulkan-loader
+  ];
+
+in
+effectiveStdenv.mkDerivation (finalAttrs: {
+  pname = "whisper-cpp";
+  version = "1.7.2";
+
+  src = fetchFromGitHub {
+    owner = "ggerganov";
+    repo = "whisper.cpp";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-y30ZccpF3SCdRGa+P3ddF1tT1KnvlI4Fexx81wZxfTk=";
+  };
+
+  # The upstream download script tries to download the models to the
+  # directory of the script, which is not writable due to being
+  # inside the nix store. This patch changes the script to download
+  # the models to the current directory of where it is being run from.
+  patches = [ ./download-models.patch ];
+
+  postPatch = ''
+    for target in examples/{bench,command,main,quantize,server,stream,talk}/CMakeLists.txt; do
+      if ! grep -q -F 'install('; then
+        echo 'install(TARGETS ''${TARGET} RUNTIME)' >> $target
+      fi
+    done
+  '';
+
+  nativeBuildInputs =
+    [
+      cmake
+      ninja
+      which
+      makeWrapper
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_nvcc
+      autoAddDriverRunpath
+    ];
+
+  buildInputs =
+    optional withSDL SDL2
+    ++ optionals effectiveStdenv.hostPlatform.isDarwin darwinBuildInputs
+    ++ optionals cudaSupport cudaBuildInputs
+    ++ optionals rocmSupport rocmBuildInputs
+    ++ optionals vulkanSupport vulkanBuildInputs;
+
+  cmakeFlags =
+    [
+      (cmakeBool "WHISPER_BUILD_EXAMPLES" true)
+      (cmakeBool "GGML_CUDA" cudaSupport)
+      (cmakeBool "GGML_HIPBLAS" rocmSupport)
+      (cmakeBool "GGML_VULKAN" vulkanSupport)
+      (cmakeBool "WHISPER_SDL2" withSDL)
+      (cmakeBool "GGML_LTO" true)
+      (cmakeBool "GGML_NATIVE" false)
+      (cmakeBool "BUILD_SHARED_LIBS" (!effectiveStdenv.hostPlatform.isStatic))
+    ]
+    ++ optionals (effectiveStdenv.hostPlatform.isx86 && !effectiveStdenv.hostPlatform.isStatic) [
+      (cmakeBool "GGML_BACKEND_DL" true)
+      (cmakeBool "GGML_CPU_ALL_VARIANTS" true)
+    ]
+    ++ optionals cudaSupport [
+      (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+    ]
+    ++ optionals rocmSupport [
+      (cmakeFeature "CMAKE_C_COMPILER" "hipcc")
+      (cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
+
+      # Build all targets supported by rocBLAS. When updating search for TARGET_LIST_ROCM
+      # in https://github.com/ROCmSoftwarePlatform/rocBLAS/blob/develop/CMakeLists.txt
+      # and select the line that matches the current nixpkgs version of rocBLAS.
+      "-DAMDGPU_TARGETS=${rocmGpuTargets}"
+    ]
+    ++ optionals coreMLSupport [
+      (cmakeBool "WHISPER_COREML" true)
+      (cmakeBool "WHISPER_COREML_ALLOW_FALLBACK" true)
+    ]
+    ++ optionals metalSupport [
+      (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
+      (cmakeBool "GGML_METAL" true)
+      (cmakeBool "GGML_METAL_EMBED_LIBRARY" true)
+    ];
+
+  postInstall = ''
+    # Add "whisper-cpp" prefix before every command
+    mv -v $out/bin/{main,whisper-cpp}
+
+    for file in $out/bin/*; do
+      if [[ -x "$file" && -f "$file" && "$(basename $file)" != "whisper-cpp" ]]; then
+        mv -v "$file" "$out/bin/whisper-cpp-$(basename $file)"
+      fi
+    done
+
+    install -v -D -m755 $src/models/download-ggml-model.sh $out/bin/whisper-cpp-download-ggml-model
+
+    wrapProgram $out/bin/whisper-cpp-download-ggml-model \
+      --prefix PATH : ${lib.makeBinPath [ wget ]}
+  '';
+
+  requiredSystemFeatures = optionals rocmSupport [ "big-parallel" ]; # rocmSupport multiplies build time by the number of GPU targets, which takes arround 30 minutes on a 16-cores system to build
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/whisper-cpp --help >/dev/null
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Port of OpenAI's Whisper model in C/C++";
+    longDescription = ''
+      To download the models as described in the project's readme, you may
+      use the `whisper-cpp-download-ggml-model` binary from this package.
+    '';
+    homepage = "https://github.com/ggerganov/whisper.cpp";
+    license = lib.licenses.mit;
+    mainProgram = "whisper-cpp";
+    platforms = lib.platforms.all;
+    broken = coreMLSupport;
+    badPlatforms = optionals cudaSupport lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
+      dit7ya
+      hughobrien
+      aviallon
+    ];
+  };
+})
diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
deleted file mode 100644
index e8ddeb672a19..000000000000
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ /dev/null
@@ -1,199 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  apple-sdk_11,
-  ninja,
-  fetchFromGitHub,
-  SDL2,
-  wget,
-  which,
-  autoAddDriverRunpath,
-  makeWrapper,
-
-  metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
-  coreMLSupport ? stdenv.hostPlatform.isDarwin && false, # FIXME currently broken
-
-  config,
-  cudaSupport ? config.cudaSupport,
-  cudaPackages ? { },
-
-  rocmSupport ? config.rocmSupport,
-  rocmPackages ? { },
-  rocmGpuTargets ? builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets,
-
-  vulkanSupport ? false,
-  shaderc,
-  vulkan-headers,
-  vulkan-loader,
-
-  withSDL ? true,
-}:
-
-assert metalSupport -> stdenv.hostPlatform.isDarwin;
-assert coreMLSupport -> stdenv.hostPlatform.isDarwin;
-
-let
-  # It's necessary to consistently use backendStdenv when building with CUDA support,
-  # otherwise we get libstdc++ errors downstream.
-  # cuda imposes an upper bound on the gcc version, e.g. the latest gcc compatible with cudaPackages_11 is gcc11
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
-  inherit (lib)
-    cmakeBool
-    cmakeFeature
-    optional
-    optionals
-    optionalString
-    forEach
-    ;
-
-  darwinBuildInputs = [ apple-sdk_11 ];
-
-  cudaBuildInputs = with cudaPackages; [
-    cuda_cccl # <nv/target>
-
-    # A temporary hack for reducing the closure size, remove once cudaPackages
-    # have stopped using lndir: https://github.com/NixOS/nixpkgs/issues/271792
-    cuda_cudart
-    libcublas
-  ];
-
-  rocmBuildInputs = with rocmPackages; [
-    clr
-    hipblas
-    rocblas
-  ];
-
-  vulkanBuildInputs = [
-    shaderc
-    vulkan-headers
-    vulkan-loader
-  ];
-
-in
-effectiveStdenv.mkDerivation (finalAttrs: {
-  pname = "whisper-cpp";
-  version = "1.7.2";
-
-  src = fetchFromGitHub {
-    owner = "ggerganov";
-    repo = "whisper.cpp";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-y30ZccpF3SCdRGa+P3ddF1tT1KnvlI4Fexx81wZxfTk=";
-  };
-
-  # The upstream download script tries to download the models to the
-  # directory of the script, which is not writable due to being
-  # inside the nix store. This patch changes the script to download
-  # the models to the current directory of where it is being run from.
-  patches = [ ./download-models.patch ];
-
-  postPatch = ''
-    for target in examples/{bench,command,main,quantize,server,stream,talk}/CMakeLists.txt; do
-      if ! grep -q -F 'install('; then
-        echo 'install(TARGETS ''${TARGET} RUNTIME)' >> $target
-      fi
-    done
-  '';
-
-  nativeBuildInputs =
-    [
-      cmake
-      ninja
-      which
-      makeWrapper
-    ]
-    ++ lib.optionals cudaSupport [
-      cudaPackages.cuda_nvcc
-      autoAddDriverRunpath
-    ];
-
-  buildInputs =
-    optional withSDL SDL2
-    ++ optionals effectiveStdenv.hostPlatform.isDarwin darwinBuildInputs
-    ++ optionals cudaSupport cudaBuildInputs
-    ++ optionals rocmSupport rocmBuildInputs
-    ++ optionals vulkanSupport vulkanBuildInputs;
-
-  cmakeFlags =
-    [
-      (cmakeBool "WHISPER_BUILD_EXAMPLES" true)
-      (cmakeBool "GGML_CUDA" cudaSupport)
-      (cmakeBool "GGML_HIPBLAS" rocmSupport)
-      (cmakeBool "GGML_VULKAN" vulkanSupport)
-      (cmakeBool "WHISPER_SDL2" withSDL)
-      (cmakeBool "GGML_LTO" true)
-      (cmakeBool "GGML_NATIVE" false)
-      (cmakeBool "BUILD_SHARED_LIBS" (!effectiveStdenv.hostPlatform.isStatic))
-    ]
-    ++ optionals (effectiveStdenv.hostPlatform.isx86 && !effectiveStdenv.hostPlatform.isStatic) [
-      (cmakeBool "GGML_BACKEND_DL" true)
-      (cmakeBool "GGML_CPU_ALL_VARIANTS" true)
-    ]
-    ++ optionals cudaSupport [
-      (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
-    ]
-    ++ optionals rocmSupport [
-      (cmakeFeature "CMAKE_C_COMPILER" "hipcc")
-      (cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
-
-      # Build all targets supported by rocBLAS. When updating search for TARGET_LIST_ROCM
-      # in https://github.com/ROCmSoftwarePlatform/rocBLAS/blob/develop/CMakeLists.txt
-      # and select the line that matches the current nixpkgs version of rocBLAS.
-      "-DAMDGPU_TARGETS=${rocmGpuTargets}"
-    ]
-    ++ optionals coreMLSupport [
-      (cmakeBool "WHISPER_COREML" true)
-      (cmakeBool "WHISPER_COREML_ALLOW_FALLBACK" true)
-    ]
-    ++ optionals metalSupport [
-      (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
-      (cmakeBool "GGML_METAL" true)
-      (cmakeBool "GGML_METAL_EMBED_LIBRARY" true)
-    ];
-
-  postInstall = ''
-    # Add "whisper-cpp" prefix before every command
-    mv -v $out/bin/{main,whisper-cpp}
-
-    for file in $out/bin/*; do
-      if [[ -x "$file" && -f "$file" && "$(basename $file)" != "whisper-cpp" ]]; then
-        mv -v "$file" "$out/bin/whisper-cpp-$(basename $file)"
-      fi
-    done
-
-    install -v -D -m755 $src/models/download-ggml-model.sh $out/bin/whisper-cpp-download-ggml-model
-
-    wrapProgram $out/bin/whisper-cpp-download-ggml-model \
-      --prefix PATH : ${lib.makeBinPath [ wget ]}
-  '';
-
-  requiredSystemFeatures = optionals rocmSupport [ "big-parallel" ]; # rocmSupport multiplies build time by the number of GPU targets, which takes arround 30 minutes on a 16-cores system to build
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/whisper-cpp --help >/dev/null
-    runHook postInstallCheck
-  '';
-
-  meta = {
-    description = "Port of OpenAI's Whisper model in C/C++";
-    longDescription = ''
-      To download the models as described in the project's readme, you may
-      use the `whisper-cpp-download-ggml-model` binary from this package.
-    '';
-    homepage = "https://github.com/ggerganov/whisper.cpp";
-    license = lib.licenses.mit;
-    mainProgram = "whisper-cpp";
-    platforms = lib.platforms.all;
-    broken = coreMLSupport;
-    badPlatforms = optionals cudaSupport lib.platforms.darwin;
-    maintainers = with lib.maintainers; [
-      dit7ya
-      hughobrien
-      aviallon
-    ];
-  };
-})
diff --git a/pkgs/tools/audio/openai-whisper-cpp/download-models.patch b/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
deleted file mode 100644
index 7589c2ef36f8..000000000000
--- a/pkgs/tools/audio/openai-whisper-cpp/download-models.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-diff --git a/models/download-ggml-model.sh b/models/download-ggml-model.sh
-index 1f1075b..7476c8e 100755
---- a/models/download-ggml-model.sh
-+++ b/models/download-ggml-model.sh
-@@ -12,18 +12,6 @@ pfx="resolve/main/ggml"
- BOLD="\033[1m"
- RESET='\033[0m'
- 
--# get the path of this script
--get_script_path() {
--    if [ -x "$(command -v realpath)" ]; then
--        dirname "$(realpath "$0")"
--    else
--        _ret="$(cd -- "$(dirname "$0")" >/dev/null 2>&1 || exit ; pwd -P)"
--        echo "$_ret"
--    fi
--}
--
--models_path="${2:-$(get_script_path)}"
--
- # Whisper models
- models="tiny
- tiny.en
-@@ -64,8 +52,8 @@ list_models() {
-     printf "\n\n"
- }
- 
--if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
--    printf "Usage: %s <model> [models_path]\n" "$0"
-+if [ "$#" -ne 1 ]; then
-+    printf "Usage: %s <model>\n" "$0"
-     list_models
-     printf "___________________________________________________________\n"
-     printf "${BOLD}.en${RESET} = english-only ${BOLD}-q5_[01]${RESET} = quantized ${BOLD}-tdrz${RESET} = tinydiarize\n"
-@@ -94,8 +82,6 @@ echo "$model" | grep -q '^"tdrz"*$'
- 
- printf "Downloading ggml model %s from '%s' ...\n" "$model" "$src"
- 
--cd "$models_path" || exit
--
- if [ -f "ggml-$model.bin" ]; then
-     printf "Model %s already exists. Skipping download.\n" "$model"
-     exit 0
-@@ -116,7 +102,7 @@ if [ $? -ne 0 ]; then
-     exit 1
- fi
- 
--printf "Done! Model '%s' saved in '%s/ggml-%s.bin'\n" "$model" "$models_path" "$model"
-+printf "Done! Model '%s' saved in 'ggml-%s.bin'\n" "$model" "$model"
- printf "You can now use it like this:\n\n"
--printf "  $ ./main -m %s/ggml-%s.bin -f samples/jfk.wav\n" "$models_path" "$model"
-+printf "  $ whisper-cpp -m ggml-%s.bin -f samples/jfk.wav\n" "$model"
- printf "\n"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0caa29545e4..473eeeeff9da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8143,12 +8143,6 @@ with pkgs;
 
   openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
 
-  whisper-cpp = callPackage ../tools/audio/openai-whisper-cpp { };
-
-  whisper-cpp-vulkan = whisper-cpp.override {
-    vulkanSupport = true;
-  };
-
   openocd-rp2040 = openocd.overrideAttrs (old: {
     pname = "openocd-rp2040";
     src = fetchFromGitHub {
@@ -8420,6 +8414,10 @@ with pkgs;
     inherit (llvmPackages) clang-unwrapped;
   };
 
+  whisper-cpp-vulkan = whisper-cpp.override {
+    vulkanSupport = true;
+  };
+
   watson-ruby = callPackage ../development/tools/misc/watson-ruby { };
 
   xmake = darwin.apple_sdk_11_0.callPackage ../development/tools/build-managers/xmake {
