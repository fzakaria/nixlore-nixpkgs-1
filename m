From: "Owen Shepherd" <owen@owen.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_12.compiler-rt: fix symlink conflict on darwin
Date: Sat, 15 Jun 2024 17:53:50 +0000
Message-ID: <320106.patch.6015862b4bdb@nixpkgs.nixlore.dev>
In-Reply-To: <320106@nixpkgs.nixlore.dev>
References: <320106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320106/commits/6015862b4bdbfbad3f622616fb6058bc50f6c4c1
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-duplicate-atomics-symlink.patch       | 19 +++++++++++++++++++
 .../development/compilers/llvm/12/default.nix |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/llvm/12/compiler-rt/fix-duplicate-atomics-symlink.patch

diff --git a/pkgs/development/compilers/llvm/12/compiler-rt/fix-duplicate-atomics-symlink.patch b/pkgs/development/compilers/llvm/12/compiler-rt/fix-duplicate-atomics-symlink.patch
new file mode 100644
index 000000000000..67a917a03c94
--- /dev/null
+++ b/pkgs/development/compilers/llvm/12/compiler-rt/fix-duplicate-atomics-symlink.patch
@@ -0,0 +1,19 @@
+diff --git a/compiler-rt/lib/builtins/CMakeLists.txt b/compiler-rt/lib/builtins/CMakeLists.txt
+index 73b6bead8424..73acce29b1a4 100644
+--- a/compiler-rt/lib/builtins/CMakeLists.txt
++++ b/compiler-rt/lib/builtins/CMakeLists.txt
+@@ -525,10 +525,12 @@ foreach(pat cas swp ldadd ldclr ldeor ldset)
+   foreach(size 1 2 4 8 16)
+     foreach(model 1 2 3 4)
+       if(pat STREQUAL "cas" OR NOT size STREQUAL "16")
++        set(source_asm "${CMAKE_CURRENT_SOURCE_DIR}/aarch64/lse.S")
+         set(helper_asm "${OA_HELPERS_DIR}/outline_atomic_${pat}${size}_${model}.S")
+         add_custom_command(
+-          OUTPUT ${helper_asm}
+-          COMMAND ${CMAKE_COMMAND} -E ${COMPILER_RT_LINK_OR_COPY} "${CMAKE_CURRENT_SOURCE_DIR}/aarch64/lse.S" "${helper_asm}"
++          OUTPUT "${helper_asm}"
++          COMMAND ${CMAKE_COMMAND} -E ${COMPILER_RT_LINK_OR_COPY} "${source_asm}" "${helper_asm}"
++          DEPENDS "${source_asm}"
+         )
+         set_source_files_properties("${helper_asm}"
+           PROPERTIES
diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
index 0e498aa30356..2e16fa75ee7b 100644
--- a/pkgs/development/compilers/llvm/12/default.nix
+++ b/pkgs/development/compilers/llvm/12/default.nix
@@ -308,7 +308,7 @@ let
         ../common/compiler-rt/armv6-mcr-dmb.patch
         ../common/compiler-rt/armv6-sync-ops-no-thumb.patch
         ../common/compiler-rt/armv6-no-ldrexd-strexd.patch
-      ];
+      ] ++ lib.optional stdenv.isDarwin ./compiler-rt/fix-duplicate-atomics-symlink.patch;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
                else stdenv;
