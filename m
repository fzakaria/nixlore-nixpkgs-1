From: "Patryk Sondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lldb: fix cross compilation
Date: Tue, 21 Jan 2025 10:12:30 +0000
Message-ID: <375484.patch.8481b13c0b79@nixpkgs.nixlore.dev>
In-Reply-To: <375484@nixpkgs.nixlore.dev>
References: <375484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375484/commits/8481b13c0b794b4db4bbf43b5b6ddcb7839be88a
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         | 12 +++++---
 .../compilers/llvm/common/lldb.nix            |  8 ++++--
 .../llvm/common/lldb/fix-cross-python.patch   | 28 +++++++++++++++++++
 3 files changed, 42 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/common/lldb/fix-cross-python.patch

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 27e7e05e4d1c..13695cdb5790 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -728,10 +728,14 @@ let
                 hash = "sha256-eFcvxZaAuBsY/bda1h9212QevrXyvCHw8Cr9ngetDr0=";
               })
             ]
-            ++ lib.optional (lib.versionOlder metadata.release_version "14") (
-              metadata.getVersionFile "lldb/gnu-install-dirs.patch"
-            )
-            ++ lib.optional (lib.versionAtLeast metadata.release_version "14") ./lldb/gnu-install-dirs.patch;
+            ++ lib.optionals (lib.versionOlder metadata.release_version "14") [
+              (metadata.getVersionFile "lldb/gnu-install-dirs.patch")
+              (metadata.getVersionFile "lldb/fix-cross-python.patch")
+            ]
+            ++ lib.optionals (lib.versionAtLeast metadata.release_version "14") [
+              ./lldb/gnu-install-dirs.patch
+              ./lldb/fix-cross-python.patch
+            ];
         }
         // lib.optionalAttrs (lib.versions.major metadata.release_version == "16") {
           src = callPackage (
diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
index f4a131c47620..2553a40b3a17 100644
--- a/pkgs/development/compilers/llvm/common/lldb.nix
+++ b/pkgs/development/compilers/llvm/common/lldb.nix
@@ -18,6 +18,7 @@
 , makeWrapper
 , lua5_3
 , ninja
+, buildLlvmTools
 , runCommand
 , src ? null
 , monorepoSrc ? null
@@ -62,12 +63,10 @@ stdenv.mkDerivation (rec {
 
   nativeBuildInputs = [
     cmake
-    python3
     which
     swig
     lit
     makeWrapper
-    lua5_3
   ] ++ lib.optionals enableManpages [
     python3.pkgs.sphinx
   ] ++ lib.optionals (lib.versionOlder release_version "18" && enableManpages) [
@@ -84,6 +83,8 @@ stdenv.mkDerivation (rec {
     libedit
     libxml2
     libllvm
+    python3
+    lua5_3
   ] ++ lib.optionals (lib.versionAtLeast release_version "16") [
     # Starting with LLVM 16, the resource dir patch is no longer enough to get
     # libclang into the rpath of the lldb executables. By putting it into
@@ -100,6 +101,9 @@ stdenv.mkDerivation (rec {
     "-DLLVM_ENABLE_RTTI=OFF"
     "-DClang_DIR=${lib.getDev libclang}/lib/cmake"
     "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
+    "-DLLVM_TABLEGEN=${buildLlvmTools.tblgen}/bin/llvm-tblgen"
+    "-DCLANG_TABLEGEN=${buildLlvmTools.tblgen}/bin/clang-tblgen"
+    "-DLLDB_TABLEGEN_EXE=${buildLlvmTools.tblgen}/bin/lldb-tblgen"
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-DLLDB_USE_SYSTEM_DEBUGSERVER=ON"
   ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
diff --git a/pkgs/development/compilers/llvm/common/lldb/fix-cross-python.patch b/pkgs/development/compilers/llvm/common/lldb/fix-cross-python.patch
new file mode 100644
index 000000000000..560d92732ac1
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/lldb/fix-cross-python.patch
@@ -0,0 +1,28 @@
+diff --git a/lldb/CMakeLists.txt b/lldb/CMakeLists.txt
+index 85ba4fde1741..2a4482c2186e 100644
+--- a/lldb/CMakeLists.txt
++++ b/lldb/CMakeLists.txt
+@@ -59,8 +59,22 @@ if (LLDB_ENABLE_PYTHON)
+   set(cachestring_LLDB_PYTHON_EXT_SUFFIX
+     "Filename extension for native code python modules")
+ 
++  set(LLDB_USE_HOST_PYTHON FALSE)
++  if(NOT CMAKE_CROSSCOMPILING)
++    set(LLDB_USE_HOST_PYTHON TRUE)
++  else()
++    # Used when cross-compiling LLDB with Python:
++    # - `_PYTHON_HOST_PLATFORM`: Specifies the host platform, e.g., 'linux-x86_64'.
++    # - `_PYTHON_SYSCONFIGDATA_NAME`: The name of the Python configuration module containing
++    #   platform, build, and configuration details (e.g., `_sysconfigdata__linux_x86_64-linux-gnu`).
++    # If both environment variables are defined, we assume host Python can be used.
++    if(DEFINED ENV{_PYTHON_HOST_PLATFORM} and DEFINED ENV{_PYTHON_SYSCONFIGDATA_NAME})
++      set(LLDB_USE_HOST_PYTHON TRUE)
++    endif()
++  endif()
++
+   foreach(var LLDB_PYTHON_RELATIVE_PATH LLDB_PYTHON_EXE_RELATIVE_PATH LLDB_PYTHON_EXT_SUFFIX)
+-    if(NOT DEFINED ${var} AND NOT CMAKE_CROSSCOMPILING)
++    if(NOT DEFINED ${var} AND LLDB_USE_HOST_PYTHON)
+       execute_process(
+         COMMAND ${Python3_EXECUTABLE}
+           ${CMAKE_CURRENT_SOURCE_DIR}/bindings/python/get-python-config.py
