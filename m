From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc13: apply default errors from gcc14
Date: Tue, 24 Sep 2024 16:04:20 +0000
Message-ID: <344239.patch.a9e4ee4c6d81@nixpkgs.nixlore.dev>
In-Reply-To: <344239@nixpkgs.nixlore.dev>
References: <344239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344239/commits/a9e4ee4c6d814f84189d6ca11f5aa716cadb38cb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We wanted to update GCC to 14.  We were okay with fixing all the new
errors, but ultimately it had to be rolled back due to stability
issues.

We don't know at what point in the 25.05 release cycle the next
release will come out, so let's get ready by taking care of the new
errors in advance.  Once GCC 14 is the default, this should be
reverted.

Source: https://gcc.gnu.org/gcc-14/porting_to.html
---
 pkgs/development/compilers/gcc/all.nix | 43 ++++++++++++++++----------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/gcc/all.nix b/pkgs/development/compilers/gcc/all.nix
index 5d5abb82c3eb..cfbb0ed734d6 100644
--- a/pkgs/development/compilers/gcc/all.nix
+++ b/pkgs/development/compilers/gcc/all.nix
@@ -8,7 +8,7 @@
 , threadsCross
 , noSysDirs
 , lowPrio
-, wrapCC
+, wrapCCWith
 }@args:
 
 let
@@ -17,22 +17,33 @@ let
     let
       atLeast = lib.versionAtLeast majorMinorVersion;
       attrName = "gcc${lib.replaceStrings ["."] [""] majorMinorVersion}";
-      pkg = lowPrio (wrapCC (callPackage ./default.nix ({
-        inherit noSysDirs;
-        inherit majorMinorVersion;
-        reproducibleBuild = true;
-        profiledCompiler = false;
-        libcCross = if stdenv.targetPlatform != stdenv.buildPlatform then args.libcCross else null;
-        threadsCross = if stdenv.targetPlatform != stdenv.buildPlatform then threadsCross else { };
-        isl = if       stdenv.hostPlatform.isDarwin then null
-              else if    atLeast "9"   then isl_0_20
-              else    /* atLeast "7" */     isl_0_17;
-      } // lib.optionalAttrs (!(atLeast "9")) {
-        # gcc 10 is too strict to cross compile gcc <= 8
-        stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then gcc9Stdenv else stdenv;
-      })));
+      pkg = lowPrio (wrapCCWith {
+        cc = callPackage ./default.nix ({
+          inherit noSysDirs;
+          inherit majorMinorVersion;
+          reproducibleBuild = true;
+          profiledCompiler = false;
+          libcCross = if stdenv.targetPlatform != stdenv.buildPlatform then args.libcCross else null;
+          threadsCross = if stdenv.targetPlatform != stdenv.buildPlatform then threadsCross else { };
+          isl = if       stdenv.hostPlatform.isDarwin then null
+                else if    atLeast "9"   then isl_0_20
+                else    /* atLeast "7" */     isl_0_17;
+        } // lib.optionalAttrs (!(atLeast "9")) {
+          # gcc 10 is too strict to cross compile gcc <= 8
+          stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then gcc9Stdenv else stdenv;
+        });
+        # In preparation for GCC 14 becoming the default,
+        # backport the new default errors to GCC 13.
+        nixSupport.cc-cflags = lib.optionals (atLeast "13") [
+          "-Werror=implicit-int"
+          "-Werror=implicit-function-declaration"
+          "-Werror=declaration-missing-parameter-type"
+          "-Werror=return-mismatch"
+          "-Werror=int-conversion"
+          "-Werror=incompatible-pointer-types"
+        ];
+      });
     in
       lib.nameValuePair attrName pkg;
 in
 lib.listToAttrs (map gccForMajorMinorVersion versions.allMajorVersions)
-
