From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libcxx: move pname
Date: Mon, 31 Mar 2025 03:48:01 +0000
Message-ID: <394784.patch.c2abbd9a7df5@nixpkgs.nixlore.dev>
In-Reply-To: <394784@nixpkgs.nixlore.dev>
References: <394784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394784/commits/c2abbd9a7df5e1c95bcdefb6dd3a0b4354e1de13
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libcxx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index a47ba2d46219..929d31c49738 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -26,7 +26,6 @@
 # https://github.com/NixOS/nixpkgs/issues/269548
 assert cxxabi == null || !stdenv.hostPlatform.isDarwin;
 let
-  pname = "libcxx";
   cxxabiName = "lib${if cxxabi == null then "cxxabi" else cxxabi.libName}";
   runtimes = [ "libcxx" ] ++ lib.optional (cxxabi == null) "libcxxabi";
 
@@ -34,7 +33,7 @@ let
   useLLVM = stdenv.hostPlatform.useLLVM or false;
 
   src' = if monorepoSrc != null then
-    runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''
+    runCommand "libcxx-src-${version}" { inherit (monorepoSrc) passthru; } (''
       mkdir -p "$out/llvm"
     '' + (lib.optionalString (lib.versionAtLeast release_version "14") ''
       cp -r ${monorepoSrc}/cmake "$out"
@@ -118,7 +117,8 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version cmakeFlags;
+  pname = "libcxx";
+  inherit version cmakeFlags;
 
   src = src';
 
