From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] opencl-clang_14: init at 14.0.0-unstable-2024-07-09
Date: Sun, 13 Jul 2025 19:39:23 +0000
Message-ID: <424900.patch.998de77f09da@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900/commits/998de77f09da7b5fdfd150db261494b2e85a144d
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit re-introduces a legacy version of opencl-clang, which is required as a dependency for the Intel oneAPI Base/HPC Toolkits.

The package is based off of the one from commit
 4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc
with the only change being assigning myself as maintainer.

View the original file here: https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/pkgs/by-name/op/opencl-clang/package.nix
---
 pkgs/by-name/op/opencl-clang/14.nix | 125 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |   2 +
 2 files changed, 127 insertions(+)
 create mode 100644 pkgs/by-name/op/opencl-clang/14.nix

diff --git a/pkgs/by-name/op/opencl-clang/14.nix b/pkgs/by-name/op/opencl-clang/14.nix
new file mode 100644
index 000000000000..df8a00b43c39
--- /dev/null
+++ b/pkgs/by-name/op/opencl-clang/14.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  applyPatches,
+  fetchFromGitHub,
+  cmake,
+  git,
+  llvmPackages_14,
+  spirv-llvm-translator,
+  buildWithPatches ? true,
+}:
+let
+  addPatches =
+    component: pkg:
+    pkg.overrideAttrs (oldAttrs: {
+      postPatch =
+        oldAttrs.postPatch or ""
+        + ''
+          for p in ${passthru.patchesOut}/${component}/*; do
+            patch -p1 -i "$p"
+          done
+        '';
+    });
+
+  llvmPkgs = llvmPackages_14;
+  inherit (llvmPkgs) llvm;
+  spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
+  libclang = if buildWithPatches then passthru.libclang else llvmPkgs.libclang;
+
+  passthru = rec {
+    spirv-llvm-translator = spirv-llvm-translator';
+    llvm = addPatches "llvm" llvmPkgs.llvm;
+    libclang = addPatches "clang" llvmPkgs.libclang;
+
+    clang-unwrapped = libclang.out;
+    clang = llvmPkgs.clang.override {
+      cc = clang-unwrapped;
+    };
+
+    patchesOut = stdenv.mkDerivation {
+      pname = "opencl-clang-patches";
+      inherit version src;
+      # Clang patches assume the root is the llvm root dir
+      # but clang root in nixpkgs is the clang sub-directory
+      postPatch = ''
+        for filename in patches/clang/*.patch; do
+          substituteInPlace "$filename" \
+            --replace-fail "a/clang/" "a/" \
+            --replace-fail "b/clang/" "b/"
+        done
+      '';
+
+      installPhase = ''
+        [ -d patches ] && cp -r patches/ $out || mkdir $out
+        mkdir -p $out/clang $out/llvm
+      '';
+    };
+  };
+
+  version = "14.0.0-unstable-2024-07-09";
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "intel";
+      repo = "opencl-clang";
+      # https://github.com/intel/opencl-clang/compare/ocl-open-140
+      rev = "470cf0018e1ef6fc92eda1356f5f31f7da452abc";
+      hash = "sha256-Ja+vJ317HI3Nh45kcAMhyLVTIqyy6pE5KAsKs4ou9J8=";
+    };
+
+    patches = [
+      # Build script tries to find Clang OpenCL headers under ${llvm}
+      # Work around it by specifying that directory manually.
+      ./opencl-headers-dir.patch
+    ];
+
+    postPatch =
+      ''
+        # fix not be able to find clang from PATH
+        substituteInPlace cl_headers/CMakeLists.txt \
+          --replace-fail " NO_DEFAULT_PATH" ""
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        # Uses linker flags that are not supported on Darwin.
+        sed -i -e '/SET_LINUX_EXPORTS_FILE/d' CMakeLists.txt
+        substituteInPlace CMakeLists.txt \
+          --replace-fail '-Wl,--no-undefined' ""
+      '';
+  };
+in
+stdenv.mkDerivation {
+  pname = "opencl-clang";
+  inherit version src;
+
+  nativeBuildInputs = [
+    cmake
+    git
+    llvm.dev
+  ];
+
+  buildInputs = [
+    libclang
+    llvm
+    spirv-llvm-translator'
+  ];
+
+  cmakeFlags = [
+    "-DPREFERRED_LLVM_VERSION=${lib.getVersion llvm}"
+    "-DOPENCL_HEADERS_DIR=${lib.getLib libclang}/lib/clang/${lib.getVersion libclang}/include/"
+
+    "-DLLVMSPIRV_INCLUDED_IN_LLVM=OFF"
+    "-DSPIRV_TRANSLATOR_DIR=${spirv-llvm-translator'}"
+  ];
+
+  inherit passthru;
+
+  meta = {
+    homepage = "https://github.com/intel/opencl-clang/";
+    description = "Clang wrapper library with an OpenCL-oriented API and the ability to compile OpenCL C kernels to SPIR-V modules";
+    license = lib.licenses.ncsa;
+    maintainers = [ lib.maintainers.blenderfreaky ];
+    platforms = lib.platforms.all;
+    # error: invalid value 'CL3.0' in '-cl-std=CL3.0'
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f06b87b3923..1568d880f9f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3257,6 +3257,8 @@ with pkgs;
 
   open-interpreter = with python3Packages; toPythonApplication open-interpreter;
 
+  opencl-clang_14 = callPackage ../by-name/op/opencl-clang/14.nix { };
+
   openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
 
   openmvs = callPackage ../applications/science/misc/openmvs {
