From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: move src
Date: Sun, 30 Mar 2025 06:27:31 +0000
Message-ID: <394539.patch.6fc11816581b@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/6fc11816581b34aa75796415c9a3bbd3163e5327
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix   | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 6ae15af1d1fe..8940966a4b35 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -47,8 +47,13 @@ let
     && lib.versionAtLeast release_version "16";
   inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
   noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "compiler-rt${lib.optionalString (haveLibc) "-libc"}";
+  inherit version;
 
-  src' =
+  src =
     if monorepoSrc != null then
       runCommand "compiler-rt-src-${version}" { inherit (monorepoSrc) passthru; } (
         ''
@@ -63,13 +68,7 @@ let
       )
     else
       src;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "compiler-rt${lib.optionalString (haveLibc) "-libc"}";
-  inherit version;
 
-  src = src';
   sourceRoot = "${finalAttrs.src.name}/compiler-rt";
 
   patches =
