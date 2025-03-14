From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: move shortVersion
Date: Fri, 14 Mar 2025 17:16:10 +0000
Message-ID: <389873.patch.447608aba216@nixpkgs.nixlore.dev>
In-Reply-To: <389873@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873/commits/447608aba216001d506b341251843de9120ad1d5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 2ce3c7a4c744..a266ff556333 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -43,9 +43,6 @@ let
   # LLVM rebuild, but overriding doesn’t work when building libc++, libc++abi,
   # and libunwind. It also wants to disable LTO in the first rebuild.
   isDarwinBootstrap = lib.getName stdenv == "bootstrap-stage-xclang-stdenv-darwin";
-
-  # Used when creating a version-suffixed symlink of libLLVM.dylib
-  shortVersion = lib.concatStringsSep "." (lib.take 1 (lib.splitString "." release_version));
 in
 
 stdenv.mkDerivation (finalAttrs:
@@ -79,7 +76,8 @@ in {
   pname = "llvm";
   inherit version;
 
-  pname = "llvm";
+  # Used when creating a version-suffixed symlink of libLLVM.dylib
+  shortVersion = lib.concatStringsSep "." (lib.take 1 (lib.splitString "." release_version));
 
   # TODO: simplify versionAtLeast condition for cmake and third-party via rebuild
   src = if monorepoSrc != null then
@@ -593,7 +591,7 @@ in {
       --replace-fail 'set(LLVM_BINARY_DIR "''${LLVM_INSTALL_PREFIX}")' 'set(LLVM_BINARY_DIR "'"$lib"'")'
   '')
   + optionalString (stdenv.hostPlatform.isDarwin && enableSharedLibraries && lib.versionOlder release_version "18") ''
-    ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${shortVersion}.dylib
+    ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-$shortVersion.dylib
   ''
   + optionalString (stdenv.hostPlatform.isDarwin && enableSharedLibraries) ''
     ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${release_version}.dylib
