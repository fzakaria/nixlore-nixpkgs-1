From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] cl-liballegro-nuklear: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:13 +0000
Message-ID: <349892.patch.c13db8a892e4@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/c13db8a892e4731079d9707ea447e25a24fe14c8
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream added the mising cl-liballegro dependency
---
 pkgs/development/lisp-modules/packages.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 84fe35dd149b..b9014abe9f04 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -9,6 +9,7 @@ let
     setAttr
     hasAttr
     optionals
+    isDerivation
     hasSuffix
     splitString
     remove
@@ -23,7 +24,8 @@ let
   # E.g. cl-unicode creating .txt files during compilation
   build-with-compile-into-pwd = args:
     let
-      build = (build-asdf-system (args // { version = args.version + "-build"; }))
+      args' = if isDerivation args then args.drvAttrs else args;
+      build = (build-asdf-system (args' // { version = args'.version + "-build"; }))
         .overrideAttrs(o: {
           buildPhase = with builtins; ''
             mkdir __fasls
@@ -37,7 +39,7 @@ let
             cp -r * $out
           '';
         });
-    in build-asdf-system (args // {
+    in build-asdf-system (args' // {
       # Patches are already applied in `build`
       patches = [];
       src = build;
@@ -71,12 +73,7 @@ let
     ];
   };
 
-  cl-liballegro-nuklear = build-with-compile-into-pwd {
-    inherit (super.cl-liballegro-nuklear) pname version src;
-    nativeBuildInputs = [ pkgs.allegro5 ];
-    nativeLibs = [ pkgs.allegro5 ];
-    lispLibs = super.cl-liballegro-nuklear.lispLibs ++ [ self.cl-liballegro ];
-  };
+  cl-liballegro-nuklear = build-with-compile-into-pwd super.cl-liballegro-nuklear;
 
   lessp = build-asdf-system {
     pname = "lessp";
