From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] squeak: move functions args into default.nix
Date: Sat, 21 Nov 2026 17:06:34 +0000
Message-ID: <591381.patch.d231606cd0e3@nixpkgs.nixlore.dev>
In-Reply-To: <591381@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381/commits/d231606cd0e3306f905255e91363ce27a700abad
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/squeak/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix               | 4 +---
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index fad38fd45b47..05d81f2d12e2 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  clangStdenv,
   fetchFromGitHub,
   fetchurl,
   fetchzip,
@@ -38,7 +38,7 @@ let
 
   nullableOr = o: default: if o == null then default else o;
 
-  bits = stdenv.hostPlatform.parsed.cpu.bits;
+  bits = clangStdenv.hostPlatform.parsed.cpu.bits;
 
   squeakVersion = nullableOr args.squeakVersion or null "5.3-19459";
   squeakVersionSplit = builtins.split "-" squeakVersion;
@@ -67,7 +67,7 @@ let
         "sha256-quwmhpJlb2fp0fI9b03fBxSR44j1xmHPW20wkSqTOhQ=";
   });
 in
-stdenv.mkDerivation {
+clangStdenv.mkDerivation {
   pname = "squeak";
   version = squeakVersion;
 
@@ -179,7 +179,7 @@ stdenv.mkDerivation {
       # C23 default rejects implicit declarations (e.g. close() without <unistd.h>).
       "-std=gnu17"
     ]
-    ++ (lib.optionals stdenv.cc.isClang [
+    ++ (lib.optionals clangStdenv.cc.isClang [
       # LLVM 16 turned these into errors (rightly, perhaps.)
       # Allow this package to continue to build despite this change.
       "-Wno-error=int-conversion"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a700efc3be2a..e24d343e086c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3747,9 +3747,7 @@ with pkgs;
     coursier = coursier.override { jre = jdk8; };
   };
 
-  squeak = callPackage ../development/compilers/squeak {
-    stdenv = clangStdenv;
-  };
+  squeak = callPackage ../development/compilers/squeak { };
 
   swiftPackages = recurseIntoAttrs (callPackage ./swift-packages.nix { });
   inherit (swiftPackages)
