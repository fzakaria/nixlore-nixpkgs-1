From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] runCommandWith: Move static arrays into higher scope
Date: Tue, 28 Nov 2023 23:59:54 +0000
Message-ID: <270759.patch.c2c91718c200@nixpkgs.nixlore.dev>
In-Reply-To: <270759@nixpkgs.nixlore.dev>
References: <270759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270759/commits/c2c91718c200f4534661b4937ac1c86292ecd409
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/trivial-builders/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 744c7807f463..84074de5b767 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -70,6 +70,14 @@ rec {
     let
       # prevent infinite recursion for the default stdenv value
       defaultStdenv = stdenv;
+
+      # Preallocated for performance
+      passAsFile = [ "buildCommand" ];
+      handledArgs = [ "passAsFile" ];
+      runLocalAttrs = {
+        preferLocalBuild = true;
+        allowSubstitutes = false;
+      };
     in
     {
     # which stdenv to use, defaults to a stdenv with a C compiler, pkgs.stdenv
@@ -85,8 +93,7 @@ rec {
     stdenv.mkDerivation ({
       enableParallelBuilding = true;
       inherit buildCommand name;
-      passAsFile = [ "buildCommand" ]
-        ++ (derivationArgs.passAsFile or []);
+      passAsFile = passAsFile ++ (derivationArgs.passAsFile or []);
     }
     // lib.optionalAttrs (! derivationArgs?meta) {
       pos = let args = builtins.attrNames derivationArgs; in
@@ -94,11 +101,8 @@ rec {
         then builtins.unsafeGetAttrPos (builtins.head args) derivationArgs
         else null;
     }
-    // (lib.optionalAttrs runLocal {
-          preferLocalBuild = true;
-          allowSubstitutes = false;
-       })
-    // builtins.removeAttrs derivationArgs [ "passAsFile" ]);
+    // (lib.optionalAttrs runLocal runLocalAttrs)
+    // builtins.removeAttrs derivationArgs handledArgs);
 
 
   /* Writes a text file to the nix store.
