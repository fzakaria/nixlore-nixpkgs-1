From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.compiler-rt: fix android prebuilt toolchain
Date: Mon, 07 Oct 2024 14:25:51 +0000
Message-ID: <347095.patch.04250551229c@nixpkgs.nixlore.dev>
In-Reply-To: <347095@nixpkgs.nixlore.dev>
References: <347095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347095/commits/04250551229c8eed262d44596439c69be1b41afe
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/common/compiler-rt/default.nix          |  6 +++---
 .../compilers/llvm/common/default.nix            | 16 ++++++++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 241fad158c3c..e9bb579ae778 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -41,8 +41,8 @@ let
   # use clean up the `cmakeFlags` rats nest below.
   haveLibcxx = stdenv.cc.libcxx != null;
   isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic && lib.versionAtLeast release_version "16";
-  inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
-  noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
+  inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows isAndroid;
+  noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows || isAndroid;
 
   baseName = "compiler-rt";
   pname = baseName + lib.optionalString (haveLibc) "-libc";
@@ -193,7 +193,7 @@ stdenv.mkDerivation ({
   # Hack around weird upsream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
     ln -s "$out/lib"/*/* "$out/lib"
-  '' + lib.optionalString (useLLVM && stdenv.hostPlatform.isLinux) ''
+  '' + lib.optionalString (useLLVM && stdenv.hostPlatform.isLinux && !isAndroid) ''
     ln -s $out/lib/*/clang_rt.crtbegin-*.o $out/lib/crtbegin.o
     ln -s $out/lib/*/clang_rt.crtend-*.o $out/lib/crtend.o
     # Note the history of crt{begin,end}S in previous versions of llvm in nixpkg:
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 1826215ba3ef..2996a5bbfc08 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -887,6 +887,19 @@ let
         }
       );
 
+      clangLibcNoRt = wrapCCWith (
+        rec {
+          cc = tools.clang-unwrapped;
+          libcxx = null;
+          bintools = bintools';
+          extraPackages = [ ];
+          extraBuildCommands = mkExtraBuildCommands0 cc;
+        }
+        // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "15") {
+          nixSupport.cc-cflags = [ "-fno-exceptions" ];
+        }
+      );
+
       clangNoLibcNoRt = wrapCCWith (
         rec {
           cc = tools.clang-unwrapped;
@@ -1044,6 +1057,9 @@ let
           # Darwin needs to use a bootstrap stdenv to avoid an infinite recursion when cross-compiling.
           if stdenv.hostPlatform.isDarwin then
             overrideCC darwin.bootstrapStdenv buildLlvmTools.clangNoLibcNoRt
+          else if stdenv.targetPlatform.isAndroid then
+            # on android, compiler-rt requires libc in order to compile. For example, see lib/builtins/os_version_check.c.
+            overrideCC stdenv buildLlvmTools.clangLibcNoRt
           else
             overrideCC stdenv buildLlvmTools.clangNoLibcNoRt;
       };
