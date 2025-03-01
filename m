From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensbi: 1.5.1 -> 1.6
Date: Sat, 01 Mar 2025 20:06:40 +0000
Message-ID: <386196.patch.0c307850463f@nixpkgs.nixlore.dev>
In-Reply-To: <386196@nixpkgs.nixlore.dev>
References: <386196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386196/commits/0c307850463f2cce3a03237a4464f9e5b79ba0a6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/riscv-software-src/opensbi/compare/v1.5.1...v1.6
---
 pkgs/by-name/op/opensbi/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/opensbi/package.nix b/pkgs/by-name/op/opensbi/package.nix
index 6dabf942c200..de08b61f0892 100644
--- a/pkgs/by-name/op/opensbi/package.nix
+++ b/pkgs/by-name/op/opensbi/package.nix
@@ -8,15 +8,15 @@
   withFDT ? null,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opensbi";
-  version = "1.5.1";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "riscv-software-src";
     repo = "opensbi";
-    rev = "v${version}";
-    hash = "sha256-qb3orbmZJtesIBj9F2OX+BhrlctymZA1ZIbV/GVa0lU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X3j+4hdNDq36O/vFdlnd/QvDVIkXtvFbheFaZwf4GQY=";
   };
 
   postPatch = ''
@@ -45,11 +45,11 @@ stdenv.mkDerivation rec {
   dontStrip = true;
   dontPatchELF = true;
 
-  meta = with lib; {
+  meta = {
     description = "RISC-V Open Source Supervisor Binary Interface";
     homepage = "https://github.com/riscv-software-src/opensbi";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
       ius
       nickcao
       zhaofengli
@@ -59,4 +59,4 @@ stdenv.mkDerivation rec {
       "riscv32-linux"
     ];
   };
-}
+})
