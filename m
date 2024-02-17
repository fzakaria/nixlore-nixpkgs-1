From: "pca006132" <john.lck40@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] llvmPackages.bolt: init at 17.0.6
Date: Sat, 17 Feb 2024 18:17:03 +0000
Message-ID: <289587.patch.afac434fc522@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587/commits/afac434fc522e995ff1e3c5ac6d012c493b26799
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/16/default.nix |   5 +
 .../llvm/17/bolt/gnu-install-dirs.patch       |  48 ++++++
 .../compilers/llvm/17/bolt/tablegen.patch     | 116 +++++++++++++
 .../development/compilers/llvm/17/default.nix |   5 +
 .../compilers/llvm/common/bolt/cmake.patch    | 154 ++++++++++++++++++
 .../compilers/llvm/common/bolt/default.nix    |  45 +++++
 .../compilers/llvm/common/bolt/riscv.patch    |  13 ++
 7 files changed, 386 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/17/bolt/gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/llvm/17/bolt/tablegen.patch
 create mode 100644 pkgs/development/compilers/llvm/common/bolt/cmake.patch
 create mode 100644 pkgs/development/compilers/llvm/common/bolt/default.nix
 create mode 100644 pkgs/development/compilers/llvm/common/bolt/riscv.patch

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 66185071f22b..4d659335f417 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -119,6 +119,11 @@ in let
       python3 = pkgs.python3;  # don't use python-boot
     });
 
+    # broken, added to avoid evaluation error on Darwin
+    bolt = callPackage ../common/bolt {
+      inherit llvm_meta;
+    };
+
     # pick clang appropriate for package set we are targeting
     clang =
       /**/ if stdenv.targetPlatform.useLLVM or false then tools.clangUseLLVM
diff --git a/pkgs/development/compilers/llvm/17/bolt/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/17/bolt/gnu-install-dirs.patch
new file mode 100644
index 000000000000..ad67fc684193
--- /dev/null
+++ b/pkgs/development/compilers/llvm/17/bolt/gnu-install-dirs.patch
@@ -0,0 +1,48 @@
+diff --git a/runtime/CMakeLists.txt b/runtime/CMakeLists.txt
+index 8472ce00b..441f174be 100644
+--- a/runtime/CMakeLists.txt
++++ b/runtime/CMakeLists.txt
+@@ -15,12 +15,10 @@ add_library(bolt_rt_instr STATIC
+   instr.cpp
+   ${CMAKE_CURRENT_BINARY_DIR}/config.h
+   )
+-set_target_properties(bolt_rt_instr PROPERTIES ARCHIVE_OUTPUT_DIRECTORY "${LLVM_LIBRARY_DIR}")
+ add_library(bolt_rt_hugify STATIC
+   hugify.cpp
+   ${CMAKE_CURRENT_BINARY_DIR}/config.h
+   )
+-set_target_properties(bolt_rt_hugify PROPERTIES ARCHIVE_OUTPUT_DIRECTORY "${LLVM_LIBRARY_DIR}")
+ 
+ set(BOLT_RT_FLAGS
+   -ffreestanding
+@@ -36,18 +34,23 @@ target_include_directories(bolt_rt_instr PRIVATE ${CMAKE_CURRENT_BINARY_DIR})
+ target_compile_options(bolt_rt_hugify PRIVATE ${BOLT_RT_FLAGS})
+ target_include_directories(bolt_rt_hugify PRIVATE ${CMAKE_CURRENT_BINARY_DIR})
+ 
+-install(TARGETS bolt_rt_instr DESTINATION "lib${LLVM_LIBDIR_SUFFIX}")
+-install(TARGETS bolt_rt_hugify DESTINATION "lib${LLVM_LIBDIR_SUFFIX}")
++install(TARGETS bolt_rt_instr
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}")
++install(TARGETS bolt_rt_hugify
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}")
+ 
+ if (CMAKE_CXX_COMPILER_ID MATCHES ".*Clang.*")
+   add_library(bolt_rt_instr_osx STATIC
+     instr.cpp
+     ${CMAKE_CURRENT_BINARY_DIR}/config.h
+   )
+-  set_target_properties(bolt_rt_instr_osx PROPERTIES ARCHIVE_OUTPUT_DIRECTORY "${LLVM_LIBRARY_DIR}")
+   target_include_directories(bolt_rt_instr_osx PRIVATE ${CMAKE_CURRENT_BINARY_DIR})
+   target_compile_options(bolt_rt_instr_osx PRIVATE
+     -target x86_64-apple-darwin19.6.0
+     ${BOLT_RT_FLAGS})
+-  install(TARGETS bolt_rt_instr_osx DESTINATION "lib${LLVM_LIBDIR_SUFFIX}")
++  install(TARGETS bolt_rt_instr_osx
++    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
++    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}")
+ endif()
+
+
+
diff --git a/pkgs/development/compilers/llvm/17/bolt/tablegen.patch b/pkgs/development/compilers/llvm/17/bolt/tablegen.patch
new file mode 100644
index 000000000000..faf528cbdae4
--- /dev/null
+++ b/pkgs/development/compilers/llvm/17/bolt/tablegen.patch
@@ -0,0 +1,116 @@
+diff --git a/lib/Target/AArch64/CMakeLists.txt b/lib/Target/AArch64/CMakeLists.txt
+index be03e247a..ba7be4262 100644
+--- a/lib/Target/AArch64/CMakeLists.txt
++++ b/lib/Target/AArch64/CMakeLists.txt
+@@ -4,6 +4,39 @@ set(LLVM_LINK_COMPONENTS
+   AArch64Desc
+   )
+ 
++if(BOLT_BUILT_STANDALONE)
++  # tablegen, copied from llvm/lib/Target/AAarch64/CMakeLists.txt
++  set(LLVM_TARGET_DEFINITIONS ${LLVM_MAIN_SRC_DIR}/lib/Target/AArch64/AArch64.td)
++  list(APPEND LLVM_TABLEGEN_FLAGS -I ${LLVM_MAIN_SRC_DIR}/lib/Target/AArch64)
++  tablegen(LLVM AArch64GenAsmMatcher.inc -gen-asm-matcher)
++  tablegen(LLVM AArch64GenAsmWriter.inc -gen-asm-writer)
++  tablegen(LLVM AArch64GenAsmWriter1.inc -gen-asm-writer -asmwriternum=1)
++  tablegen(LLVM AArch64GenCallingConv.inc -gen-callingconv)
++  tablegen(LLVM AArch64GenDAGISel.inc -gen-dag-isel)
++  tablegen(LLVM AArch64GenDisassemblerTables.inc -gen-disassembler)
++  tablegen(LLVM AArch64GenFastISel.inc -gen-fast-isel)
++  tablegen(LLVM AArch64GenGlobalISel.inc -gen-global-isel)
++  tablegen(LLVM AArch64GenO0PreLegalizeGICombiner.inc -gen-global-isel-combiner-matchtable
++                -combiners="AArch64O0PreLegalizerCombiner")
++  tablegen(LLVM AArch64GenPreLegalizeGICombiner.inc -gen-global-isel-combiner-matchtable
++                -combiners="AArch64PreLegalizerCombiner")
++  tablegen(LLVM AArch64GenPostLegalizeGICombiner.inc -gen-global-isel-combiner-matchtable
++                -combiners="AArch64PostLegalizerCombiner")
++  tablegen(LLVM AArch64GenPostLegalizeGILowering.inc -gen-global-isel-combiner-matchtable
++                -combiners="AArch64PostLegalizerLowering")
++  tablegen(LLVM AArch64GenInstrInfo.inc -gen-instr-info)
++  tablegen(LLVM AArch64GenMCCodeEmitter.inc -gen-emitter)
++  tablegen(LLVM AArch64GenMCPseudoLowering.inc -gen-pseudo-lowering)
++  tablegen(LLVM AArch64GenRegisterBank.inc -gen-register-bank)
++  tablegen(LLVM AArch64GenRegisterInfo.inc -gen-register-info)
++  tablegen(LLVM AArch64GenSubtargetInfo.inc -gen-subtarget)
++  tablegen(LLVM AArch64GenSystemOperands.inc -gen-searchable-tables)
++  tablegen(LLVM AArch64GenExegesis.inc -gen-exegesis)
++
++  add_public_tablegen_target(AArch64CommonTableGen)
++  include_directories(${CMAKE_CURRENT_BINARY_DIR})
++endif()
++
+ add_llvm_library(LLVMBOLTTargetAArch64
+   AArch64MCPlusBuilder.cpp
+ 
+diff --git a/lib/Target/RISCV/CMakeLists.txt b/lib/Target/RISCV/CMakeLists.txt
+index 7f9557606..6016a13a1 100644
+--- a/lib/Target/RISCV/CMakeLists.txt
++++ b/lib/Target/RISCV/CMakeLists.txt
+@@ -4,6 +4,28 @@ set(LLVM_LINK_COMPONENTS
+   RISCVDesc
+   )
+ 
++if(BOLT_BUILT_STANDALONE)
++  # tablegen, copied from llvm/lib/Target/RISCV/CMakeLists.txt
++  set(LLVM_TARGET_DEFINITIONS ${LLVM_MAIN_SRC_DIR}/lib/Target/RISCV/RISCV.td)
++  list(APPEND LLVM_TABLEGEN_FLAGS -I ${LLVM_MAIN_SRC_DIR}/lib/Target/RISCV)
++  tablegen(LLVM RISCVGenAsmMatcher.inc -gen-asm-matcher)
++  tablegen(LLVM RISCVGenAsmWriter.inc -gen-asm-writer)
++  tablegen(LLVM RISCVGenCompressInstEmitter.inc -gen-compress-inst-emitter)
++  tablegen(LLVM RISCVGenDAGISel.inc -gen-dag-isel)
++  tablegen(LLVM RISCVGenDisassemblerTables.inc -gen-disassembler)
++  tablegen(LLVM RISCVGenGlobalISel.inc -gen-global-isel)
++  tablegen(LLVM RISCVGenInstrInfo.inc -gen-instr-info)
++  tablegen(LLVM RISCVGenMCCodeEmitter.inc -gen-emitter)
++  tablegen(LLVM RISCVGenMCPseudoLowering.inc -gen-pseudo-lowering)
++  tablegen(LLVM RISCVGenRegisterBank.inc -gen-register-bank)
++  tablegen(LLVM RISCVGenRegisterInfo.inc -gen-register-info)
++  tablegen(LLVM RISCVGenSearchableTables.inc -gen-searchable-tables)
++  tablegen(LLVM RISCVGenSubtargetInfo.inc -gen-subtarget)
++
++  add_public_tablegen_target(RISCVCommonTableGen)
++  include_directories(${CMAKE_CURRENT_BINARY_DIR})
++endif()
++
+ add_llvm_library(LLVMBOLTTargetRISCV
+   RISCVMCPlusBuilder.cpp
+ 
+diff --git a/lib/Target/X86/CMakeLists.txt b/lib/Target/X86/CMakeLists.txt
+index 2b769bc7e..4527c4540 100644
+--- a/lib/Target/X86/CMakeLists.txt
++++ b/lib/Target/X86/CMakeLists.txt
+@@ -5,6 +5,32 @@ set(LLVM_LINK_COMPONENTS
+   X86Desc
+   )
+ 
++if(BOLT_BUILT_STANDALONE)
++  # tablegen, copied from llvm/lib/Target/X86/CMakeLists.txt
++  set(LLVM_TARGET_DEFINITIONS ${LLVM_MAIN_SRC_DIR}/lib/Target/X86/X86.td)
++  list(APPEND LLVM_TABLEGEN_FLAGS -I ${LLVM_MAIN_SRC_DIR}/lib/Target/X86)
++  tablegen(LLVM X86GenAsmMatcher.inc -gen-asm-matcher)
++  tablegen(LLVM X86GenAsmWriter.inc -gen-asm-writer)
++  tablegen(LLVM X86GenAsmWriter1.inc -gen-asm-writer -asmwriternum=1)
++  tablegen(LLVM X86GenCallingConv.inc -gen-callingconv)
++  tablegen(LLVM X86GenDAGISel.inc -gen-dag-isel)
++  tablegen(LLVM X86GenDisassemblerTables.inc -gen-disassembler)
++  tablegen(LLVM X86GenEVEX2VEXTables.inc -gen-x86-EVEX2VEX-tables)
++  tablegen(LLVM X86GenExegesis.inc -gen-exegesis)
++  tablegen(LLVM X86GenFastISel.inc -gen-fast-isel)
++  tablegen(LLVM X86GenGlobalISel.inc -gen-global-isel)
++  tablegen(LLVM X86GenInstrInfo.inc -gen-instr-info
++                                    -instr-info-expand-mi-operand-info=0)
++  tablegen(LLVM X86GenMnemonicTables.inc -gen-x86-mnemonic-tables -asmwriternum=1)
++  tablegen(LLVM X86GenRegisterBank.inc -gen-register-bank)
++  tablegen(LLVM X86GenRegisterInfo.inc -gen-register-info)
++  tablegen(LLVM X86GenSubtargetInfo.inc -gen-subtarget)
++  tablegen(LLVM X86GenFoldTables.inc -gen-x86-fold-tables -asmwriternum=1)
++
++  add_public_tablegen_target(X86CommonTableGen)
++  include_directories(${CMAKE_CURRENT_BINARY_DIR})
++endif()
++
+ add_llvm_library(LLVMBOLTTargetX86
+   X86MCPlusBuilder.cpp
+   X86MCSymbolizer.cpp
+
+
diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
index c8d956925345..4f92e2de9d97 100644
--- a/pkgs/development/compilers/llvm/17/default.nix
+++ b/pkgs/development/compilers/llvm/17/default.nix
@@ -114,6 +114,11 @@ in let
       python3 = pkgs.python3;  # don't use python-boot
     });
 
+    bolt = callPackage ../common/bolt {
+      inherit llvm_meta;
+      additionalPatches = [ ./bolt/gnu-install-dirs.patch ./bolt/tablegen.patch ];
+    };
+
     # pick clang appropriate for package set we are targeting
     clang =
       /**/ if stdenv.targetPlatform.useLLVM or false then tools.clangUseLLVM
diff --git a/pkgs/development/compilers/llvm/common/bolt/cmake.patch b/pkgs/development/compilers/llvm/common/bolt/cmake.patch
new file mode 100644
index 000000000000..ff587bc01921
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/bolt/cmake.patch
@@ -0,0 +1,154 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index cc3a70fa3..2e45aa79a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,15 @@
+-include(ExternalProject)
++cmake_minimum_required(VERSION 3.20.0)
++
++if(NOT DEFINED LLVM_COMMON_CMAKE_UTILS)
++  set(LLVM_COMMON_CMAKE_UTILS ${CMAKE_CURRENT_SOURCE_DIR}/../cmake)
++endif()
++include(${LLVM_COMMON_CMAKE_UTILS}/Modules/CMakePolicy.cmake
++  NO_POLICY_SCOPE)
++
++if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
++  project(bolt)
++  set(BOLT_BUILT_STANDALONE TRUE)
++endif()
+ 
+ set(BOLT_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR})
+ set(BOLT_BINARY_DIR ${CMAKE_CURRENT_BINARY_DIR})
+@@ -7,6 +18,39 @@ set(CMAKE_CXX_STANDARD 17)
+ # Add path for custom modules.
+ list(INSERT CMAKE_MODULE_PATH 0 "${BOLT_SOURCE_DIR}/cmake/modules")
+ 
++# standalone build, copied from clang
++if(BOLT_BUILT_STANDALONE)
++  set(CMAKE_CXX_STANDARD 17 CACHE STRING "C++ standard to conform to")
++  set(CMAKE_CXX_STANDARD_REQUIRED YES)
++  set(CMAKE_CXX_EXTENSIONS NO)
++
++  if(NOT MSVC_IDE)
++    set(LLVM_ENABLE_ASSERTIONS ${ENABLE_ASSERTIONS}
++      CACHE BOOL "Enable assertions")
++    # Assertions should follow llvm-config's.
++    mark_as_advanced(LLVM_ENABLE_ASSERTIONS)
++  endif()
++
++  find_package(LLVM REQUIRED HINTS "${LLVM_CMAKE_DIR}")
++  list(APPEND CMAKE_MODULE_PATH "${LLVM_DIR}")
++
++  set(LLVM_MAIN_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../llvm" CACHE PATH "Path to LLVM source tree")
++  find_program(LLVM_TABLEGEN_EXE "llvm-tblgen" ${LLVM_TOOLS_BINARY_DIR}
++    NO_DEFAULT_PATH)
++
++  # They are used as destination of target generators.
++  set(LLVM_RUNTIME_OUTPUT_INTDIR ${CMAKE_BINARY_DIR}/${CMAKE_CFG_INTDIR}/bin)
++  set(LLVM_LIBRARY_OUTPUT_INTDIR ${CMAKE_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX})
++
++  include(AddLLVM)
++  include(TableGen)
++  include_directories(${LLVM_INCLUDE_DIRS})
++
++  set( CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin )
++  set( CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib${LLVM_LIBDIR_SUFFIX} )
++  set( CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib${LLVM_LIBDIR_SUFFIX} )
++endif() # standalone
++
+ # Determine default set of targets to build -- the intersection of
+ # those BOLT supports and those LLVM is targeting.
+ set(BOLT_TARGETS_TO_BUILD_all "AArch64;X86;RISCV")
+@@ -92,6 +136,8 @@ if (BOLT_ENABLE_RUNTIME)
+   if(CMAKE_SYSROOT)
+     list(APPEND extra_args -DCMAKE_SYSROOT=${CMAKE_SYSROOT})
+   endif()
++
++  include(ExternalProject)
+   ExternalProject_Add(bolt_rt
+     SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/runtime"
+     STAMP_DIR ${CMAKE_CURRENT_BINARY_DIR}/bolt_rt-stamps
+diff --git a/lib/Utils/CMakeLists.txt b/lib/Utils/CMakeLists.txt
+index d14033142..79623b33f 100644
+--- a/lib/Utils/CMakeLists.txt
++++ b/lib/Utils/CMakeLists.txt
+@@ -1,15 +1,43 @@
++find_first_existing_vc_file("${LLVM_MAIN_SRC_DIR}" llvm_vc)
++find_first_existing_vc_file("${BOLT_SOURCE_DIR}" bolt_vc)
++
++# The VC revision include that we want to generate.
++set(version_inc "${CMAKE_CURRENT_BINARY_DIR}/VCSVersion.inc")
++
++set(generate_vcs_version_script "${LLVM_CMAKE_DIR}/GenerateVersionFromVCS.cmake")
++
++if(llvm_vc AND LLVM_APPEND_VC_REV)
++  set(llvm_source_dir ${LLVM_MAIN_SRC_DIR})
++endif()
++
++# Create custom target to generate the VC revision include.
++add_custom_command(OUTPUT "${version_inc}"
++  DEPENDS "${llvm_vc}" "${bolt_vc}" "${generate_vcs_version_script}"
++  COMMAND ${CMAKE_COMMAND} "-DNAMES=BOLT"
++                           "-DHEADER_FILE=${version_inc}"
++                           "-DBOLT_SOURCE_DIR=${BOLT_SOURCE_DIR}"
++                           "-DLLVM_VC_REPOSITORY=${llvm_vc_repository}"
++                           "-DLLVM_VC_REVISION=${llvm_vc_revision}"
++                           "-DLLVM_FORCE_VC_REVISION=${LLVM_FORCE_VC_REVISION}"
++                           "-DLLVM_FORCE_VC_REPOSITORY=${LLVM_FORCE_VC_REPOSITORY}"
++                           -P "${generate_vcs_version_script}")
++
++# Mark the generated header as being generated.
++set_source_files_properties("${version_inc}"
++  PROPERTIES GENERATED TRUE
++             HEADER_FILE_ONLY TRUE)
++
++include_directories(${CMAKE_CURRENT_BINARY_DIR})
++
+ add_llvm_library(LLVMBOLTUtils
+   CommandLineOpts.cpp
+   Utils.cpp
+-
++  ${version_inc}
+   DISABLE_LLVM_LINK_LLVM_DYLIB
+ 
+   LINK_LIBS
+   ${LLVM_PTHREAD_LIB}
+ 
+-  DEPENDS
+-  llvm_vcsrevision_h
+-
+   LINK_COMPONENTS
+   Support
+   )
+diff --git a/lib/Utils/CommandLineOpts.cpp b/lib/Utils/CommandLineOpts.cpp
+index ba296c10c..fe819821a 100644
+--- a/lib/Utils/CommandLineOpts.cpp
++++ b/lib/Utils/CommandLineOpts.cpp
+@@ -11,7 +11,7 @@
+ //===----------------------------------------------------------------------===//
+ 
+ #include "bolt/Utils/CommandLineOpts.h"
+-#include "llvm/Support/VCSRevision.h"
++#include "VCSVersion.inc"
+ 
+ using namespace llvm;
+ 
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index 89862fd59..09c482224 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -29,6 +29,14 @@ if (BOLT_LLD_EXE AND NOT "lld" IN_LIST LLVM_ENABLE_PROJECTS)
+   set_property(TARGET lld PROPERTY IMPORTED_LOCATION "${BOLT_LLD_EXE}")
+ endif()
+ 
++if (BOLT_BINUTILS_DIR)
++  add_executable(llvm-readelf IMPORTED GLOBAL)
++  set_property(TARGET llvm-readelf PROPERTY IMPORTED_LOCATION "${BOLT_BINUTILS_DIR}/llvm-readelf")
++
++  add_executable(llvm-strip IMPORTED GLOBAL)
++  set_property(TARGET llvm-strip PROPERTY IMPORTED_LOCATION "${BOLT_BINUTILS_DIR}/llvm-strip")
++endif()
++
+ list(APPEND BOLT_TEST_DEPS
+   clang
+   count
diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
new file mode 100644
index 000000000000..90204bc2fc53
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/bolt/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv , llvm_meta
+, monorepoSrc , runCommand
+, cmake, libxml2, libllvm, libclang, version, python3
+, buildLlvmTools
+, additionalPatches ? []
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bolt";
+  inherit version;
+
+  # Blank llvm dir just so relative path works
+  src = runCommand "bolt-src-${version}" { } ''
+    mkdir $out
+    cp -r ${monorepoSrc}/cmake "$out"
+    cp -r ${monorepoSrc}/${pname} "$out"
+    cp -r ${monorepoSrc}/third-party "$out"
+
+    # tablegen stuff, probably not the best way but it works...
+    cp -r ${monorepoSrc}/llvm/ "$out"
+    chmod -R +w $out/llvm
+    patch $out/llvm/lib/Target/RISCV/MCTargetDesc/RISCVMCTargetDesc.h < ${./riscv.patch}
+  '';
+
+  sourceRoot = "${src.name}/bolt";
+
+  nativeBuildInputs = [ cmake python3 ];
+
+  buildInputs = [ libllvm libclang libxml2 ];
+
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
+  ];
+
+  patches = additionalPatches ++ [ ./cmake.patch ];
+
+  outputs = [ "out" "lib" ];
+
+  meta = llvm_meta // {
+    # the patch does not work for older version
+    broken = lib.versionOlder version "17.0.0";
+    homepage = "https://github.com/llvm/llvm-project/tree/main/bolt";
+    description = "LLVM post-link optimizer.";
+  };
+}
diff --git a/pkgs/development/compilers/llvm/common/bolt/riscv.patch b/pkgs/development/compilers/llvm/common/bolt/riscv.patch
new file mode 100644
index 000000000000..0c8819395dcb
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/bolt/riscv.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/Target/RISCV/MCTargetDesc/RISCVMCTargetDesc.h b/lib/Target/RISCV/MCTargetDesc/RISCVMCTargetDesc.h
+index 3cfddb530..3fca9ef7b 100644
+--- a/lib/Target/RISCV/MCTargetDesc/RISCVMCTargetDesc.h
++++ b/lib/Target/RISCV/MCTargetDesc/RISCVMCTargetDesc.h
+@@ -13,7 +13,6 @@
+ #ifndef LLVM_LIB_TARGET_RISCV_MCTARGETDESC_RISCVMCTARGETDESC_H
+ #define LLVM_LIB_TARGET_RISCV_MCTARGETDESC_RISCVMCTARGETDESC_H
+ 
+-#include "llvm/Config/config.h"
+ #include "llvm/MC/MCTargetOptions.h"
+ #include "llvm/Support/DataTypes.h"
+ #include <memory>
+
