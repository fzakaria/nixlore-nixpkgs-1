From: "pca006132" <john.lck40@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bolt_18: init at 18.1.1
Date: Sat, 17 Feb 2024 18:17:05 +0000
Message-ID: <289587.patch.760dae41d3f4@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587/commits/760dae41d3f417a0e3e4b1fa27cbd089f5ec36b4
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/18/bolt/gnu-install-dirs.patch       |  48 +++++++
 .../compilers/llvm/18/bolt/tablegen.patch     | 124 ++++++++++++++++++
 .../development/compilers/llvm/18/default.nix |   5 +
 pkgs/top-level/all-packages.nix               |   1 +
 4 files changed, 178 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/18/bolt/gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/llvm/18/bolt/tablegen.patch

diff --git a/pkgs/development/compilers/llvm/18/bolt/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/bolt/gnu-install-dirs.patch
new file mode 100644
index 000000000000..0912d2e6dfcd
--- /dev/null
+++ b/pkgs/development/compilers/llvm/18/bolt/gnu-install-dirs.patch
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
+ if (CMAKE_CXX_COMPILER_ID MATCHES ".*Clang.*" AND CMAKE_SYSTEM_NAME STREQUAL "Darwin")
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
diff --git a/pkgs/development/compilers/llvm/18/bolt/tablegen.patch b/pkgs/development/compilers/llvm/18/bolt/tablegen.patch
new file mode 100644
index 000000000000..dfe9fea2c469
--- /dev/null
+++ b/pkgs/development/compilers/llvm/18/bolt/tablegen.patch
@@ -0,0 +1,124 @@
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
++  tablegen(LLVM AArch64GenO0PreLegalizeGICombiner.inc -gen-global-isel-combiner
++                -combiners="AArch64O0PreLegalizerCombiner")
++  tablegen(LLVM AArch64GenPreLegalizeGICombiner.inc -gen-global-isel-combiner
++                -combiners="AArch64PreLegalizerCombiner")
++  tablegen(LLVM AArch64GenPostLegalizeGICombiner.inc -gen-global-isel-combiner
++                -combiners="AArch64PostLegalizerCombiner")
++  tablegen(LLVM AArch64GenPostLegalizeGILowering.inc -gen-global-isel-combiner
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
+@@ -4,6 +4,37 @@ set(LLVM_LINK_COMPONENTS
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
++  tablegen(LLVM RISCVGenMacroFusion.inc -gen-macro-fusion-pred)
++  tablegen(LLVM RISCVGenDAGISel.inc -gen-dag-isel)
++  tablegen(LLVM RISCVGenDisassemblerTables.inc -gen-disassembler)
++  tablegen(LLVM RISCVGenInstrInfo.inc -gen-instr-info)
++  tablegen(LLVM RISCVGenMCCodeEmitter.inc -gen-emitter)
++  tablegen(LLVM RISCVGenMCPseudoLowering.inc -gen-pseudo-lowering)
++  tablegen(LLVM RISCVGenRegisterBank.inc -gen-register-bank)
++  tablegen(LLVM RISCVGenRegisterInfo.inc -gen-register-info)
++  tablegen(LLVM RISCVGenSearchableTables.inc -gen-searchable-tables)
++  tablegen(LLVM RISCVGenSubtargetInfo.inc -gen-subtarget)
++
++  set(LLVM_TARGET_DEFINITIONS ${LLVM_MAIN_SRC_DIR}/lib/Target/RISCV/RISCVGISel.td)
++  tablegen(LLVM RISCVGenGlobalISel.inc -gen-global-isel)
++  tablegen(LLVM RISCVGenO0PreLegalizeGICombiner.inc -gen-global-isel-combiner
++                -combiners="RISCVO0PreLegalizerCombiner")
++  tablegen(LLVM RISCVGenPreLegalizeGICombiner.inc -gen-global-isel-combiner
++                -combiners="RISCVPreLegalizerCombiner")
++  tablegen(LLVM RISCVGenPostLegalizeGICombiner.inc -gen-global-isel-combiner
++                -combiners="RISCVPostLegalizerCombiner")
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
++  tablegen(LLVM X86GenCompressEVEXTables.inc -gen-x86-compress-evex-tables)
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
diff --git a/pkgs/development/compilers/llvm/18/default.nix b/pkgs/development/compilers/llvm/18/default.nix
index dd3000c04259..7637cb840eec 100644
--- a/pkgs/development/compilers/llvm/18/default.nix
+++ b/pkgs/development/compilers/llvm/18/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d66f775e9ef..6668c74fa690 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15417,6 +15417,7 @@ with pkgs;
   };
 
   bolt_17 = llvmPackages_17.bolt;
+  bolt_18 = llvmPackages_18.bolt;
 
   bun = callPackage ../development/web/bun { };
 
