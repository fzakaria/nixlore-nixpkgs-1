From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] build-support/emacs: Move static lists into higher scopes
Date: Tue, 28 Nov 2023 23:59:52 +0000
Message-ID: <270759.patch.abbe7a715f00@nixpkgs.nixlore.dev>
In-Reply-To: <270759@nixpkgs.nixlore.dev>
References: <270759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270759/commits/abbe7a715f0008ecf7c1396e23b27e5aa5aec3ee
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/emacs/generic.nix |  6 +++++-
 pkgs/build-support/emacs/melpa.nix   | 18 +++++++-----------
 pkgs/build-support/emacs/trivial.nix |  2 --
 3 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/emacs/generic.nix b/pkgs/build-support/emacs/generic.nix
index 291f45d513b7..2d66fecf7818 100644
--- a/pkgs/build-support/emacs/generic.nix
+++ b/pkgs/build-support/emacs/generic.nix
@@ -2,6 +2,10 @@
 
 { lib, stdenv, emacs, texinfo, writeText, gcc, ... }:
 
+let
+  handledArgs = [ "buildInputs" "packageRequires" "meta" ];
+in
+
 { pname
 , version
 , buildInputs ? []
@@ -83,4 +87,4 @@ stdenv.mkDerivation (finalAttrs: ({
   '';
 }
 
-// removeAttrs args [ "buildInputs" "packageRequires" "meta" ]))
+// removeAttrs args handledArgs))
diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
index 85bc8aa37b3a..d5862df1a138 100644
--- a/pkgs/build-support/emacs/melpa.nix
+++ b/pkgs/build-support/emacs/melpa.nix
@@ -3,7 +3,9 @@
 
 { lib, stdenv, fetchFromGitHub, emacs, texinfo, writeText, gcc }:
 
-with lib;
+let
+  handledArgs = [ "meta" ];
+in
 
 { /*
     pname: Nix package name without special symbols and without version or
@@ -20,14 +22,6 @@ with lib;
 , ...
 }@args:
 
-let
-
-  defaultMeta = {
-    homepage = args.src.meta.homepage or "https://melpa.org/#/${pname}";
-  };
-
-in
-
 import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
 
   ename =
@@ -104,7 +98,9 @@ import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; } ({
     runHook postInstall
   '';
 
-  meta = defaultMeta // meta;
+  meta = {
+    homepage = args.src.meta.homepage or "https://melpa.org/#/${pname}";
+  } // meta;
 }
 
-// removeAttrs args [ "meta" ])
+// removeAttrs args handledArgs)
diff --git a/pkgs/build-support/emacs/trivial.nix b/pkgs/build-support/emacs/trivial.nix
index abe4d761c6b5..11c28c0133e4 100644
--- a/pkgs/build-support/emacs/trivial.nix
+++ b/pkgs/build-support/emacs/trivial.nix
@@ -2,8 +2,6 @@
 
 { callPackage, lib, ... }@envargs:
 
-with lib;
-
 args:
 
 callPackage ./generic.nix envargs ({
