From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: move pname
Date: Sun, 30 Mar 2025 06:27:30 +0000
Message-ID: <394539.patch.eb909dd52ec3@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/eb909dd52ec3b318e967b98b98a6df8d61d27f69
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix            | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 6b486d88cb50..6ae15af1d1fe 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -48,8 +48,6 @@ let
   inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
   noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
 
-  pname = "compiler-rt${lib.optionalString (haveLibc) "-libc"}";
-
   src' =
     if monorepoSrc != null then
       runCommand "compiler-rt-src-${version}" { inherit (monorepoSrc) passthru; } (
@@ -68,7 +66,8 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
+  pname = "compiler-rt${lib.optionalString (haveLibc) "-libc"}";
+  inherit version;
 
   src = src';
   sourceRoot = "${finalAttrs.src.name}/compiler-rt";
