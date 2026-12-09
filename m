From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocmPackages.rccl: cleanup
Date: Wed, 09 Dec 2026 22:43:22 +0000
Message-ID: <600067.patch.fb069db67aee@nixpkgs.nixlore.dev>
In-Reply-To: <600067@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067/commits/fb069db67aee108385717695202189e4c01ad634
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209224322.shsRPMnE0yii-YwkPHawMPXHSjsmY3_gcBpXUcxnd6M@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/7/rccl/default.nix           | 85 +++++++++++++------
 1 file changed, 58 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix
index 09ac9001b7df..8ea4828016b5 100644
--- a/pkgs/development/rocm-modules/7/rccl/default.nix
+++ b/pkgs/development/rocm-modules/7/rccl/default.nix
@@ -31,10 +31,6 @@
 let
   useAsan = buildTests;
   useUbsan = buildTests;
-  san = lib.optionalString (useAsan || useUbsan) (
-    "-fno-gpu-sanitize -fsanitize=undefined "
-    + (lib.optionalString useAsan "-fsanitize=address -shared-libsan ")
-  );
 in
 # Note: we can't properly test or make use of multi-node collective ops
 # https://github.com/NixOS/nixpkgs/issues/366242 tracks kernel support
@@ -101,52 +97,87 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DHIP_CLANG_NUM_PARALLEL_JOBS=4"
-    "-DROCM_PATH=${clr}"
-    "-DHIP_COMPILER=${clr}/bin/amdclang++"
-    "-DCMAKE_CXX_COMPILER=${clr}/bin/amdclang++"
-    "-DROCM_PATCH_VERSION=${rocm-core.ROCM_LIBPATCH_VERSION}"
-    "-DROCM_VERSION=${rocm-core.ROCM_LIBPATCH_VERSION}"
-    "-DBUILD_BFD=OFF" # Can't get it to detect bfd.h
-    "-DENABLE_MSCCL_KERNEL=ON"
+    (lib.cmakeFeature "HIP_CLANG_NUM_PARALLEL_JOBS" "4")
+    (lib.cmakeFeature "ROCM_PATH" clr.outPath)
+    (lib.cmakeFeature "HIP_COMPILER" "${clr}/bin/amdclang++")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${clr}/bin/amdclang++")
+    (lib.cmakeFeature "ROCM_PATCH_VERSION" rocm-core.ROCM_LIBPATCH_VERSION)
+    (lib.cmakeFeature "ROCM_VERSION" rocm-core.ROCM_LIBPATCH_VERSION)
+    (lib.cmakeBool "BUILD_BFD" false) # Can't get it to detect bfd.h
+    (lib.cmakeBool "ENABLE_MSCCL_KERNEL" true)
+
     # Only built for gfx942/gfx950 (dropped with a warning otherwise), opt-in at runtime with RCCL_MSCCLPP_ENABLE=1
-    "-DENABLE_MSCCLPP=ON"
+    (lib.cmakeBool "ENABLE_MSCCLPP" true)
+
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
     # AMD can't make up their minds and keep changing which one is used in different projects.
-    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
-    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+    (lib.cmakeFeature "AMDGPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
+    (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
   ]
   ++ lib.optionals buildTests [
-    "-DBUILD_TESTS=ON"
+    (lib.cmakeBool "BUILD_TESTS" true)
   ];
 
   # -O2 and -fno-strict-aliasing due to UB issues in RCCL :c
   # Reported upstream
-  env.CFLAGS = "-I${clr}/include -I${roctracer}/include -O2 -fno-strict-aliasing ${san}-fno-omit-frame-pointer -momit-leaf-frame-pointer";
-  env.CXXFLAGS = "-I${clr}/include -I${roctracer}/include -O2 -fno-strict-aliasing ${san}-fno-omit-frame-pointer -momit-leaf-frame-pointer";
-  env.LDFLAGS = "${san}";
+  env =
+    let
+      sanFlags = lib.optionals (useAsan || useUbsan) (
+        [
+          "-fno-gpu-sanitize"
+          "-fsanitize=undefined"
+        ]
+        ++ lib.optionals useAsan [
+          "-fsanitize=address"
+          "-shared-libsan"
+        ]
+      );
+
+      cflags = [
+        "-I${clr}/include"
+        "-I${roctracer}/include"
+        "-O2"
+        "-fno-strict-aliasing"
+        "-fno-omit-frame-pointer"
+        "-momit-leaf-frame-pointer"
+      ]
+      ++ sanFlags;
+    in
+    {
+      CFLAGS = toString cflags;
+      CXXFLAGS = toString cflags;
+      LDFLAGS = toString sanFlags;
+    };
+
   postPatch = ''
     patchShebangs src tools
     substituteInPlace CMakeLists.txt \
-      --replace-fail '${"\${HOST_OS_ID}"}' '"ubuntu"' \
-      --replace-fail 'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIR})' \
-      'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIRS})'
+      --replace-fail \
+        '${"\${HOST_OS_ID}"}' \
+        '"ubuntu"' \
+      --replace-fail \
+        'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIR})' \
+        'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIRS})'
   ''
   # Sub-project used to build the vendored MSCCL++; CMake 4 rejects a minimum below 3.5
   + ''
     substituteInPlace cmake/DownloadProject.CMakeLists.cmake.in \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.2)" "cmake_minimum_required(VERSION 3.10)"
+      --replace-fail \
+        "cmake_minimum_required(VERSION 2.8.2)" \
+        "cmake_minimum_required(VERSION 3.10)"
   '';
 
   postInstall =
     lib.optionalString useAsan ''
-      patchelf --add-needed ${clr}/llvm/lib/linux/libclang_rt.asan-${stdenv.hostPlatform.parsed.cpu.name}.so $out/lib/librccl.so
+      patchelf \
+        --add-needed ${clr}/llvm/lib/linux/libclang_rt.asan-${stdenv.hostPlatform.parsed.cpu.name}.so \
+        $out/lib/librccl.so
     ''
     + lib.optionalString buildTests ''
       mkdir -p $test/bin
