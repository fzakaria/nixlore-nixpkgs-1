From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Wed, 11 Dec 2024 22:16:11 +0000
Message-ID: <360320.c2537313264@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2537313264
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the patch... it's for abcl - surely doesn't apply anymore, but at least to communicate the gist of it.

```patch
diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
index c681ff47cc8f..ac17149895f5 100644
--- a/pkgs/development/compilers/abcl/default.nix
+++ b/pkgs/development/compilers/abcl/default.nix
@@ -6,6 +6,9 @@
 , jdk
 , makeWrapper
 , stripJavaArchivesHook
+# Lisp-specific options:
+, asdf
+, packageOverrides ? (self: super: {})
 }:
 
 let
@@ -53,7 +56,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    pkgs = (commonLispPackagesFor {
+      inherit asdf;
+      pkg = finalAttrs.finalPackage;
+      faslExt = "abcl";
+    }).overrideScope packageOverrides;
+    withPackages = lispWithPackages finalAttrs.finalPackage.pkgs;
+  };
 
   meta = {
     description = "A JVM-based Common Lisp implementation";
diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index 6bec2c3513db..acb405f49a58 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -319,4 +319,7 @@ let
       inherit pkgs withPackages withOverrides buildASDFSystem;
     };
 
-in wrapLisp
+in {
+  inherit wrapLisp commonLispPackagesFor lispWithPackages;
+}
+  
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a23cccbcd12..5d6627db05ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25240,9 +25240,10 @@ with pkgs;
   wrapLisp = callPackage ../development/lisp-modules/nix-cl.nix {};
 
   # Armed Bear Common Lisp
-  abcl = wrapLisp {
-    pkg = callPackage ../development/compilers/abcl { };
-    faslExt = "abcl";
+  abcl = callPackage ../development/compilers/abcl {
+    inherit (callPackage ../development/lisp-modules/nix-cl.nix {})
+      commonLispPackagesFor
+      lispWithPackages;
   };
 
   # Clozure Common Lisp

```
