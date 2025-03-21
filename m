From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] flang,flang-rt: add initial packages
Date: Fri, 21 Mar 2025 20:33:29 +0000
Message-ID: <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
In-Reply-To: <391942@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942/commits/11f9ea1598716fe74ab92ae385b594d995f66854
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         | 22 +++++
 .../llvm/common/flang-rt/default.nix          | 77 ++++++++++++++++++
 .../compilers/llvm/common/flang/default.nix   | 81 +++++++++++++++++++
 3 files changed, 180 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/common/flang-rt/default.nix
 create mode 100644 pkgs/development/compilers/llvm/common/flang/default.nix

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 225abc626e42..9f2378372f12 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -474,6 +474,25 @@ let
       bolt = callPackage ./bolt {
       };
     }
+    // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "21") {
+      flang-unwrapped = callPackage ./flang {
+        # The C++ template instantiations in flang frequently cause g++ to be
+        # OOM-killed, so use clang++ instead.
+        stdenv = overrideCC stdenv buildLlvmTools.clang;
+      };
+      flang = wrapCCWith (rec {
+        inherit (buildLlvmTools.clang) libcxx;
+        cc = tools.flang-unwrapped;
+        bintools = bintools';
+        extraPackages = [ targetLlvmLibraries.flang-rt ];
+        extraBuildCommands =
+          mkExtraBuildCommands0 cc
+          + ''
+            ln -s "${targetLlvmLibraries.flang-rt}/lib/clang/${clangVersion}/lib/${stdenv.targetPlatform.config}" "$rsrc"/lib
+            echo -L"$rsrc"/lib >> $out/nix-support/cc-ldflags
+          '';
+      });
+    }
   );
 
   libraries = lib.makeExtensible (
@@ -581,6 +600,9 @@ let
         libc = if stdenv.targetPlatform.libc == "llvm" then libraries.libc-full else libraries.libc-overlay;
       }
     )
+    // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "21") {
+      flang-rt = callPackage ./flang-rt { };
+    }
   );
 
   noExtend = extensible: lib.attrsets.removeAttrs extensible [ "extend" ];
diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
new file mode 100644
index 000000000000..2698b2059694
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  llvm_meta,
+  src ? null,
+  monorepoSrc ? null,
+  runCommand,
+  cmake,
+  libclang,
+  libllvm,
+  mlir,
+  ninja,
+  python3,
+  flang-unwrapped,
+  version,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flang-rt";
+  inherit version;
+
+  src =
+    if monorepoSrc != null then
+      runCommand "${finalAttrs.pname}-src-${version}"
+        {
+          inherit (monorepoSrc) passthru;
+        }
+        (''
+          mkdir -p "$out"
+          cp -r ${monorepoSrc}/cmake "$out"
+
+          mkdir -p "$out/llvm"
+          cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
+          cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
+          cp -r ${monorepoSrc}/third-party "$out"
+
+          cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
+          cp -r ${monorepoSrc}/flang "$out"
+          cp -r ${monorepoSrc}/runtimes "$out"
+        '')
+    else
+      src;
+
+  sourceRoot = "${finalAttrs.src.name}/runtimes";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    flang-unwrapped
+    cmake
+    ninja
+    python3
+  ];
+  buildInputs = [
+    libclang
+    libllvm
+    mlir
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "LLVM_DEFAULT_TARGET_TRIPLE" stdenv.hostPlatform.config)
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${flang-unwrapped}/bin/flang")
+    (lib.cmakeBool "CMAKE_Fortran_COMPILER_WORKS" true)
+    (lib.cmakeBool "CMAKE_Fortran_COMPILER_SUPPORTS_F90" true)
+    (lib.cmakeFeature "CLANG_DIR" "${libclang.dev}/lib/cmake/clang")
+    (lib.cmakeFeature "MLIR_DIR" "${mlir.dev}/lib/cmake/mlir")
+    (lib.cmakeFeature "LLVM_DIR" "${libllvm.dev}/lib/cmake/llvm")
+    (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "flang-rt")
+  ];
+
+  meta = llvm_meta // {
+    homepage = "https://flang.llvm.org";
+    description = "LLVM Fortran Runtime";
+  };
+})
diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
new file mode 100644
index 000000000000..cd9544ed2306
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/flang/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  llvm_meta,
+  src ? null,
+  monorepoSrc ? null,
+  runCommand,
+  cmake,
+  libclang,
+  libllvm,
+  libxml2,
+  python3,
+  lit,
+  mlir,
+  ninja,
+  version,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flang";
+  inherit version;
+
+  src =
+
+    if monorepoSrc != null then
+      runCommand "${finalAttrs.pname}-src-${finalAttrs.version}"
+        {
+          inherit (monorepoSrc) passthru;
+        }
+        ''
+          mkdir -p "$out"
+          cp -r ${monorepoSrc}/cmake "$out"
+          cp -r ${monorepoSrc}/flang-rt "$out"
+          cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
+        ''
+    else
+      src;
+
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+  ];
+  buildInputs = [
+    libclang
+    libllvm
+    libxml2
+    mlir
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CLANG_DIR" "${libclang.dev}/lib/cmake/clang")
+    (lib.cmakeFeature "MLIR_DIR" "${mlir.dev}/lib/cmake/mlir")
+    (lib.cmakeFeature "LLVM_DIR" "${libllvm.dev}/lib/cmake/llvm")
+    (lib.cmakeBool "MLIR_LINK_MLIR_DYLIB" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lit}/bin/lit")
+    (lib.cmakeFeature "LLVM_LIT_ARGS" "-v")
+    # Tests depend on test libs from MLIR which are only available in a
+    # build tree.
+    (lib.cmakeBool "FLANG_INCLUDE_TESTS" false)
+  ];
+
+  passthru = {
+    # Used by cc-wrapper to determine whether or not the default setup hook is enabled.
+    langC = false;
+    langCC = false;
+    langFortran = true;
+    isClang = true;
+
+    hardeningUnsupportedFlags = [
+      "zerocallusedregs"
+      "stackprotector"
+    ];
+  };
+
+  meta = llvm_meta // {
+    homepage = "https://flang.llvm.org";
+    description = "LLVM Fortran Compiler";
+  };
+})
