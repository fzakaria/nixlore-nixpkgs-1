From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duckstation: build with clang
Date: Sun, 15 Dec 2024 19:56:36 +0000
Message-ID: <365429.patch.3ba1e3d83a31@nixpkgs.nixlore.dev>
In-Reply-To: <365429@nixpkgs.nixlore.dev>
References: <365429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365429/commits/3ba1e3d83a31fd694c1f251d6da6b75b211e1dfe
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with gcc:

duckstation> In function 'void* memcpy(void*, const void*, size_t)',
duckstation>     inlined from 'FileSystem::AtomicRenamedFile
FileSystem::CreateAtomicRenamedFile(std::string, const char*, Error*)'
at /build/source/src/common/file_system.cpp:1213:16:
duckstation>
/nix/store/wlavaybjbzgllhq11lib6qgr7rm8imgp-glibc-2.39-52-dev/include/bits/string_fortified.h:29:33:
warning: 'void* __builtin___memcpy_chk(void*, const void*, long unsigned
int, long unsigned int)' accessing 9223372036854775801 or more bytes at
offsets 0 and 0 overlaps 9223372036854775795 bytes at offset 6
[-Wrestrict]

Warnings before building:

duckstation>   *************** UNSUPPORTED CONFIGURATION ***************
duckstation>
duckstation>   You are not compiling DuckStation with a supported
compiler.
duckstation>
duckstation>   It may not even build successfully.
duckstation>
duckstation>   DuckStation only supports the Clang and MSVC compilers.
duckstation>
duckstation>   No support will be provided, continue at your own risk.
duckstation>
duckstation>   *********************************************************
---
 pkgs/by-name/du/duckstation/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index 9148b76144f6..65ddc92ea2de 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  llvmPackages,
   SDL2,
   callPackage,
   cmake,
@@ -31,7 +32,7 @@ let
     wrapQtAppsHook
     ;
 in
-stdenv.mkDerivation (finalAttrs: {
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   inherit (sources.duckstation) pname version src;
 
   patches = [
