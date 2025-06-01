From: "mingmingrr" <12855406+mingmingrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvc5: enable libpoly and drop antlr
Date: Sun, 01 Jun 2025 16:08:26 +0000
Message-ID: <412972.patch.7645fa316319@nixpkgs.nixlore.dev>
In-Reply-To: <412972@nixpkgs.nixlore.dev>
References: <412972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412972/commits/7645fa316319b6c9f4583f921b142c226e1ae332
X-GitHub-Login: mingmingrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpoly needed to run with --nl-conv
antlr parser support was dropped in 1.0.6
---
 pkgs/applications/science/logic/cvc5/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
index fe0c0172a88b..3fc2336f1885 100644
--- a/pkgs/applications/science/logic/cvc5/default.nix
+++ b/pkgs/applications/science/logic/cvc5/default.nix
@@ -10,10 +10,9 @@
   gmp,
   python3,
   gtest,
-  libantlr3c,
-  antlr3_4,
   boost,
   jdk,
+  libpoly,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,10 +36,9 @@ stdenv.mkDerivation rec {
     symfpu
     gmp
     gtest
-    libantlr3c
-    antlr3_4
     boost
     jdk
+    libpoly
     (python3.withPackages (
       ps: with ps; [
         pyparsing
@@ -57,7 +55,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=1"
-    "-DANTLR3_JAR=${antlr3_4}/lib/antlr/antlr-3.4-complete.jar"
+    "-DUSE_POLY=ON"
   ];
 
   doCheck = true;
