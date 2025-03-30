From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: optional string cflags link
Date: Sun, 30 Mar 2025 06:27:34 +0000
Message-ID: <394539.patch.5ad3e715f37d@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/5ad3e715f37d39ab62ee44783a363d695aff1b41
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/common/compiler-rt/default.nix       | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index a619e0b69d0f..60f050bb2530 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -147,26 +147,24 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
     ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
 
-  env =
-    {
-      NIX_CFLAGS_COMPILE = toString (
-        [
-          "-DSCUDO_DEFAULT_OPTIONS=DeleteSizeMismatch=0:DeallocationTypeMismatch=0"
-        ]
-        ++ lib.optionals (!haveLibc) [
-          # The compiler got stricter about this, and there is a usellvm patch below
-          # which patches out the assert include causing an implicit definition of
-          # assert. It would be nicer to understand why compiler-rt thinks it should
-          # be able to #include <assert.h> in the first place; perhaps it's in the
-          # wrong, or perhaps there is a way to provide an assert.h.
-          "-Wno-error=implicit-function-declaration"
-        ]
-      );
-    }
-    // lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
-      # Work around clang’s trying to invoke unprefixed-ld on Darwin when `-target` is passed.
-      NIX_CFLAGS_LINK = "--ld-path=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld";
-    };
+  env = {
+    NIX_CFLAGS_COMPILE = toString (
+      [
+        "-DSCUDO_DEFAULT_OPTIONS=DeleteSizeMismatch=0:DeallocationTypeMismatch=0"
+      ]
+      ++ lib.optionals (!haveLibc) [
+        # The compiler got stricter about this, and there is a usellvm patch below
+        # which patches out the assert include causing an implicit definition of
+        # assert. It would be nicer to understand why compiler-rt thinks it should
+        # be able to #include <assert.h> in the first place; perhaps it's in the
+        # wrong, or perhaps there is a way to provide an assert.h.
+        "-Wno-error=implicit-function-declaration"
+      ]
+    );
+
+    # Work around clang’s trying to invoke unprefixed-ld on Darwin when `-target` is passed.
+    NIX_CFLAGS_LINK = lib.optionalString (stdenv.hostPlatform.isDarwin) "--ld-path=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld";
+  };
 
   cmakeFlags =
     [
