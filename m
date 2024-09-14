From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/5]_gcc{7,8}:_use_`gcc9Stdenv`_for_cross=E2=80=90compil?= =?utf-8?q?ation?=
Date: Sat, 14 Sep 2024 01:48:39 +0000
Message-ID: <341714.patch.e55bae788253@nixpkgs.nixlore.dev>
In-Reply-To: <341714@nixpkgs.nixlore.dev>
References: <341714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341714/commits/e55bae788253ebd7c0b068046553dfb91ed3af25
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reason to use `gcc7Stdenv` here that I can see.
---
 pkgs/development/compilers/gcc/all.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/all.nix b/pkgs/development/compilers/gcc/all.nix
index 05adfbfb82c4..232241989b9a 100644
--- a/pkgs/development/compilers/gcc/all.nix
+++ b/pkgs/development/compilers/gcc/all.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , gccStdenv
-, gcc7Stdenv
+, gcc9Stdenv
 , callPackage
 , isl_0_17, isl_0_20
 , libcCross
@@ -29,7 +29,7 @@ let
               else    /* atLeast "7" */     isl_0_17;
       } // lib.optionalAttrs (!(atLeast "9")) {
         # gcc 10 is too strict to cross compile gcc <= 8
-        stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then gcc7Stdenv else stdenv;
+        stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then gcc9Stdenv else stdenv;
       })));
     in
       lib.nameValuePair attrName pkg;
