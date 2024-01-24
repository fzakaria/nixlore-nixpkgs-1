From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hobbes: fix build with stdenv
Date: Wed, 24 Jan 2024 23:45:54 +0000
Message-ID: <283626.patch.9689b6d75550@nixpkgs.nixlore.dev>
In-Reply-To: <283626@nixpkgs.nixlore.dev>
References: <283626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283626/commits/9689b6d7555001b8b0a99ee7dd036f9d07f5ea3f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hobbes/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
index 5c3eb84b2d5a..26177e84748c 100644
--- a/pkgs/development/tools/hobbes/default.nix
+++ b/pkgs/development/tools/hobbes/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, llvmPackages_10
 , fetchFromGitHub
 , cmake
 , llvm_12
@@ -10,9 +9,9 @@
 , libxml2
 , python3
 }:
-llvmPackages_10.stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "hobbes";
-  version = "unstable-2023-06-03";
+  version = "0-unstable-2023-06-03";
 
   src = fetchFromGitHub {
     owner = "morganstanley";
@@ -25,6 +24,8 @@ llvmPackages_10.stdenv.mkDerivation {
   # currently failing with "I don't know how to decode the primitive type: b'bool'"
   postPatch = ''
     rm test/Python.C
+    sed -i "13i #include <cstdint>" include/hobbes/util/array.H
+    sed -i "15i #include <signal.h>" lib/hobbes/ipc/prepl.C
   '';
 
   nativeBuildInputs = [
@@ -40,11 +41,19 @@ llvmPackages_10.stdenv.mkDerivation {
     python3
   ];
 
-  doCheck = true;
+  env.NIX_CFLAGS_COMPILE = toString ([
+    "-Wno-error=deprecated-copy"
+    "-Wno-error=mismatched-new-delete"
+  ] ++ lib.optionals stdenv.cc.isGNU [
+    "-Wno-error=dangling-reference"
+  ] ++ lib.optionals stdenv.cc.isClang [
+    "-Wno-error=unused-private-field"
+  ]);
+
+  doCheck = !stdenv.isDarwin;
   checkTarget = "test";
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A language and an embedded JIT compiler";
     longDescription = ''
       Hobbes is a a language, embedded compiler, and runtime for efficient
