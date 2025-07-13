From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lisp-modules: add nixfmt step
Date: Sun, 13 Jul 2025 19:35:27 +0000
Message-ID: <424897.patch.7992efedf07b@nixpkgs.nixlore.dev>
In-Reply-To: <424897@nixpkgs.nixlore.dev>
References: <424897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424897/commits/7992efedf07bcb443c2bb885d992066475064772
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently the imported.nix file was re-formatted using nixfmt. Adding that step
to the QL import script, to keep up the spirit. Keeps diffs smaller.
---
 .../development/lisp-modules/import/main.lisp |  6 +++-
 pkgs/development/lisp-modules/shell.nix       | 29 +++++++++++--------
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/lisp-modules/import/main.lisp b/pkgs/development/lisp-modules/import/main.lisp
index 2ab754d05a4c..6671b8f22b4f 100644
--- a/pkgs/development/lisp-modules/import/main.lisp
+++ b/pkgs/development/lisp-modules/import/main.lisp
@@ -48,8 +48,12 @@
   (format t "Dumped nix file to ~a~%"
           (truename "imported.nix")))
 
+(defun run-nix-formatter ()
+  (uiop:run-program '("nixfmt" "imported.nix")))
+
 (defun main ()
   (format t "~%")
   (init-quicklisp)
   (run-importers)
-  (gen-nix-file))
+  (gen-nix-file)
+  (run-nix-formatter))
diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
index 85b79bcbff6f..811e8d3c1d28 100644
--- a/pkgs/development/lisp-modules/shell.nix
+++ b/pkgs/development/lisp-modules/shell.nix
@@ -1,18 +1,23 @@
 let
   pkgs = import ../../../. { };
+  inherit (pkgs) mkShellNoCC sbcl nixfmt-rfc-style;
 in
-pkgs.mkShell {
-  nativeBuildInputs = [
-    (pkgs.sbcl.withPackages (
-      ps: with ps; [
-        alexandria
-        str
-        dexador
-        cl-ppcre
-        sqlite
-        arrow-macros
-        jzon
-      ]
+mkShellNoCC {
+  packages = [
+    nixfmt-rfc-style
+    (sbcl.withPackages (
+      ps:
+      builtins.attrValues {
+        inherit (ps)
+          alexandria
+          str
+          dexador
+          cl-ppcre
+          sqlite
+          arrow-macros
+          jzon
+          ;
+      }
     ))
   ];
 }
