From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: dedupe
Date: Fri, 14 Mar 2025 17:16:11 +0000
Message-ID: <389873.patch.79c2c1e11683@nixpkgs.nixlore.dev>
In-Reply-To: <389873@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873/commits/79c2c1e1168343ce4e37d18b87c422f7941ac4cf
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/common/llvm/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index a266ff556333..ed1c545ef1da 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -79,15 +79,12 @@ in {
   # Used when creating a version-suffixed symlink of libLLVM.dylib
   shortVersion = lib.concatStringsSep "." (lib.take 1 (lib.splitString "." release_version));
 
-  # TODO: simplify versionAtLeast condition for cmake and third-party via rebuild
   src = if monorepoSrc != null then
     runCommand "llvm-src-${version}" { inherit (monorepoSrc) passthru; } (''
       mkdir -p "$out"
-    '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
-      cp -r ${monorepoSrc}/cmake "$out"
-    '' + ''
       cp -r ${monorepoSrc}/llvm "$out"
     '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
+      cp -r ${monorepoSrc}/cmake "$out"
       cp -r ${monorepoSrc}/third-party "$out"
     '' + lib.optionalString enablePolly ''
       chmod u+w "$out/llvm/tools"
@@ -590,11 +587,8 @@ in {
     substituteInPlace "$dev/lib/cmake/llvm/LLVMConfig.cmake" \
       --replace-fail 'set(LLVM_BINARY_DIR "''${LLVM_INSTALL_PREFIX}")' 'set(LLVM_BINARY_DIR "'"$lib"'")'
   '')
-  + optionalString (stdenv.hostPlatform.isDarwin && enableSharedLibraries && lib.versionOlder release_version "18") ''
-    ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-$shortVersion.dylib
-  ''
   + optionalString (stdenv.hostPlatform.isDarwin && enableSharedLibraries) ''
-    ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${release_version}.dylib
+    ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${if lib.versionOlder release_version "18" then "$shortVersion" else release_version}.dylib
   ''
   + optionalString (stdenv.buildPlatform != stdenv.hostPlatform) (if stdenv.buildPlatform.canExecute stdenv.hostPlatform then ''
     ln -s $dev/bin/llvm-config $dev/bin/llvm-config-native
