From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: move post install
Date: Mon, 31 Mar 2025 02:58:43 +0000
Message-ID: <394778.patch.a60260c8ad7f@nixpkgs.nixlore.dev>
In-Reply-To: <394778@nixpkgs.nixlore.dev>
References: <394778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394778/commits/a60260c8ad7f40e0dc00afef6fc1bec7074e258e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/common/libunwind/default.nix         | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 5d14a26fa891..0695d8f2be5b 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -15,17 +15,6 @@
   devExtraCmakeFlags ? [ ],
   getVersionFile,
 }:
-let
-  postInstall =
-    lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isWindows)
-      ''
-        # libcxxabi wants to link to libunwind_shared.so (?).
-        ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so
-      ''
-    + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
-      ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
-    '';
-in
 stdenv.mkDerivation (
   finalAttrs:
   let
@@ -108,6 +97,16 @@ stdenv.mkDerivation (
           cd ../runtimes
         '';
 
+    postInstall =
+      lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isWindows)
+        ''
+          # libcxxabi wants to link to libunwind_shared.so (?).
+          ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so
+        ''
+      + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
+        ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
+      '';
+
     meta = llvm_meta // {
       # Details: https://github.com/llvm/llvm-project/blob/main/libunwind/docs/index.rst
       homepage = "https://clang.llvm.org/docs/Toolchain.html#unwind-library";
@@ -120,5 +119,4 @@ stdenv.mkDerivation (
       '';
     };
   }
-  // (if (lib.versionAtLeast release_version "15") then { inherit postInstall; } else { })
 )
