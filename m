From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] llvm/16: fix missing clangNoCompilerRtWithLibc
Date: Thu, 16 Nov 2023 07:01:00 +0000
Message-ID: <267814.patch.381fdb61ffbc@nixpkgs.nixlore.dev>
In-Reply-To: <267814@nixpkgs.nixlore.dev>
References: <267814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267814/commits/381fdb61ffbc459c7c5b1d478c51725e63169cbc
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/16/default.nix | 52 +++++++++++--------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 6ba5c7835f81..3b3fff69fe67 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -93,7 +93,7 @@ if bootBintools == null
 then tools.bintools
 else bootBintools;
 
-in {
+  in rec {
 
 libllvm = callPackage ./llvm {
 inherit llvm_meta;
@@ -277,29 +277,35 @@ nixSupport.cc-cflags = [
 ];
 };
 
-clangNoLibcWithBasicRt = wrapCCWith rec {
-cc = tools.clang-unwrapped;
-libcxx = null;
-bintools = bintoolsNoLibc';
-extraPackages = [ targetLlvmLibraries.compiler-rt-no-libc ];
-extraBuildCommands = mkExtraBuildCommandsNoLibc cc;
-nixSupport.cc-cflags = [
-  "-rtlib=compiler-rt"
-  "-B${targetLlvmLibraries.compiler-rt-no-libc}/lib"
-  "-nostdlib++"
-];
-};
+      clangWithLibcAndNoRt = wrapCCWith rec {
+        cc = tools.clang-unwrapped;
+        libcxx = null;
+        bintools = bintools';
+        extraBuildCommands = mkExtraBuildCommands0 cc;
+        nixSupport.cc-cflags = [
+          "-nostdlib++"
+        ];
+      };
 
-clangNoLibcNoRt = wrapCCWith rec {
-cc = tools.clang-unwrapped;
-libcxx = null;
-bintools = bintoolsNoLibc';
-extraPackages = [ ];
-extraBuildCommands = mkExtraBuildCommands0 cc;
-nixSupport.cc-cflags = [
-  "-nostartfiles"
-];
-};
+      clangNoLibcNoRt = wrapCCWith rec {
+        cc = tools.clang-unwrapped;
+        libcxx = null;
+        bintools = bintoolsNoLibc';
+        extraPackages = [ ];
+        extraBuildCommands = mkExtraBuildCommands0 cc;
+        nixSupport.cc-cflags = [
+          "-nostartfiles"
+        ];
+      };
+
+      clangNoCompilerRtWithLibc = clangWithLibcAndNoRt;
+    # Has to be in tools despite mostly being a library,
+    # because we use a native helper executable from a
+    # non-cross build in cross builds.
+    libclc = callPackage ../common/libclc.nix {
+      inherit buildLlvmTools;
+    };
+  });
 
 # Has to be in tools despite mostly being a library,
 # because we use a native helper executable from a
