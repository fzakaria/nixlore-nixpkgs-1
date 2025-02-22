From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] rocm-6/llvm: apply patch suggested by @shuni64 for testing
Date: Sat, 22 Feb 2025 05:55:47 +0000
Message-ID: <384159.patch.e3a661549614@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/e3a66154961422bc7bdf6eb0166afb4d373a34b4
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index d162118d0a97..68ee0bdffb11 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -19,6 +19,7 @@
   libffi,
   libxml2,
   removeReferencesTo,
+  fetchpatch,
   # Build compilers and stdenv suitable for profiling
   # compressed line tables (-g1 -gz) and
   # frame pointers for sampling profilers (-fno-omit-frame-pointer -momit-leaf-frame-pointer)
@@ -411,7 +412,18 @@ rec {
   clang-tools = llvmPackagesRocm.clang-tools.override {
     inherit clang-unwrapped clang;
   };
-  inherit (llvmPackagesRocm) compiler-rt compiler-rt-libc;
+  # inherit (llvmPackagesRocm) compiler-rt compiler-rt-libc;
+  compiler-rt-libc = llvmPackagesRocm.compiler-rt-libc.overrideAttrs (old: {
+    patches = old.patches ++ [
+      (fetchpatch {
+        name = "Fix-missing-main-function-in-float16-bfloat16-support-checks.patch";
+        url = "https://github.com/ROCm/llvm-project/commit/68d8b3846ab1e6550910f2a9a685690eee558af2.patch";
+        hash = "sha256-Db+L1HFMWVj4CrofsGbn5lnMoCzEcU+7q12KKFb17/g=";
+        relative = "compiler-rt";
+      })
+    ];
+  });
+  compiler-rt = compiler-rt-libc;
   bintools = wrapBintoolsWith {
     bintools = llvmPackagesRocm.bintools-unwrapped.override {
       inherit lld llvm;
