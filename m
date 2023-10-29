From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] llvmPackages_16.clang: use the stdenv libc++ on Darwin
Date: Sun, 29 Oct 2023 03:54:20 +0000
Message-ID: <264091.patch.da8ba1473e2d@nixpkgs.nixlore.dev>
In-Reply-To: <264091@nixpkgs.nixlore.dev>
References: <264091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264091/commits/da8ba1473e2d441997aafa503858878118d81ef2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change treats the top-level libc++ as the “system” libc++ on
Darwin, matching the way libstdc++ is used on Linux. The approach it
takes is to use the requested version’s libc++ headers while linking
against the top-level library. This is safe to do because libc++ is
built with the stable ABI on Darwin by default.

This change is necessary to support building a package with one version
of clang while linking against libraries that are built with different
versions. Otherwise, if they both use C++, they will link against
different versions of libc++ and (probably) crash at runtime. Examples of
where this is an issue include older versions of nodejs building with
clang 15 and darktable (which is currently built with clang 13).
---
 .../development/compilers/llvm/16/default.nix | 49 ++++++++++++++++++-
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index a9ffac74123a..270c3caeaa39 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -50,7 +50,7 @@ in
       (gitRelease != null)
       (officialRelease != null))
     ("must specify `gitRelease` or `officialRelease`" +
-      (lib.optionalString (gitRelease != null) " — not both"));
+      (lib.optionalString (gitRelease != null) " � not both"));
 let
   monorepoSrc' = monorepoSrc;
 in let
@@ -157,6 +157,51 @@ in let
     # pick clang appropriate for package set we are targeting
     clang =
       /**/ if stdenv.targetPlatform.useLLVM or false then tools.clangUseLLVM
+      # Treat Darwin’s top-level libc++ as the standard one for the platform. Otherwise, binaries
+      # built with a non-default version of clang can end up linked against multiple versions of
+      # libc++ simultaneously, which can lead to runtime crashes when both dylibs are loaded.
+      # Note that the headers from the requested clang will be used, but the runtime library
+      # will be the default version for Darwin. This is okay because libc++ defaults to building
+      # with the stable API (LIBCXX_ABI_VERSION is 1).
+      else if stdenv.targetPlatform.isDarwin then (
+        let
+          llvmLibcxxVersion = lib.getVersion llvmLibcxx;
+          stdenvLibcxxVersion = lib.getVersion stdenvLibcxx;
+
+          stdenvLibcxx = pkgs.stdenv.cc.libcxx;
+          stdenvCxxabi = pkgs.stdenv.cc.libcxx.cxxabi;
+
+          llvmLibcxx = tools.libcxxClang.libcxx;
+          llvmCxxabi = tools.libcxxClang.libcxx.cxxabi;
+
+          libcxx = pkgs.runCommand "${stdenvLibcxx.name}-${llvmLibcxxVersion}" {
+            outputs = [ "out" "dev" ];
+            inherit cxxabi;
+            isLLVM = true;
+          } ''
+            mkdir -p "$dev/nix-support"
+            ln -s '${stdenvLibcxx}' "$out"
+            echo '${stdenvLibcxx}' > "$dev/nix-support/propagated-build-inputs"
+            ln -s '${lib.getDev llvmLibcxx}/include' "$dev/include"
+          '';
+
+          cxxabi = pkgs.runCommand "${stdenvCxxabi.name}-${llvmLibcxxVersion}" {
+            outputs = [ "out" "dev" ];
+            inherit (stdenvCxxabi) libName;
+          } ''
+            mkdir -p "$dev/nix-support"
+            ln -s '${stdenvCxxabi}' "$out"
+            echo '${stdenvCxxabi}' > "$dev/nix-support/propagated-build-inputs"
+            ln -s '${lib.getDev llvmCxxabi}/include' "$dev/include"
+          '';
+        in
+        if llvmLibcxxVersion != stdenvLibcxxVersion
+          then tools.libcxxClang.override {
+            inherit libcxx;
+            extraPackages = [ cxxabi targetLlvmLibraries.compiler-rt ];
+          }
+        else tools.libcxxClang
+      )
       else if (pkgs.targetPackages.stdenv or stdenv).cc.isGNU then tools.libstdcxxClang
       else tools.libcxxClang;
 
@@ -226,7 +271,7 @@ in let
     # fully LLVM toolchain from scratch. No GCC toolchain should be
     # pulled in. As a consequence, it is very quick to build different
     # targets provided by LLVM and we can also build for what GCC
-    # doesn’t support like LLVM. Probably we should move to some other
+    # doesn�t support like LLVM. Probably we should move to some other
     # file.
 
     bintools-unwrapped = callPackage ../common/bintools.nix { };
