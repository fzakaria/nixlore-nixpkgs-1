From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 15:17:06 +0000
Message-ID: <369421.patch.288378273ed1@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421/commits/288378273ed14345938afede6cd684aef3a5d95d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the `recurseIntoAttrs` behaviour consistent regardless of whether
 `newScope` is provided, and is more coherent with nixpkgs convention.
---
 lib/filesystem.nix | 20 +++++++++-----------
 lib/tests/misc.nix |  8 +++++---
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 49e4f8363513..fca39797c3ca 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -380,7 +380,6 @@ in
     let
       inherit (lib)
         concatMapAttrs
-        id
         makeScope
         recurseIntoAttrs
         removeSuffix
@@ -434,13 +433,12 @@ in
     if pathExists defaultPath then
       # if `${directory}/package.nix` exists, call it directly
       callPackage defaultPath { }
-    else if args ? newScope then
-      # Create a new scope and mark it `recurseForDerivations`.
-      # This lets the packages refer to each other.
-      # See:
-      #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
-      #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
-      recurseIntoAttrs (
+    else recurseIntoAttrs (
+      if args ? newScope then
+        # Create a new scope, letting the packages refer to each other.
+        # See:
+        #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
+        #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
         makeScope newScope (
           self:
           # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
@@ -451,7 +449,7 @@ in
             }
           )
         )
-      )
-    else
-      processDir args;
+      else
+        processDir args
+    );
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f5f1fb5e7c2d..b664d47effab 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3913,17 +3913,19 @@ runTests {
       callPackage = path: overrides: import path overrides;
       directory = ./packages-from-directory/plain;
     };
-    expected = {
+    expected = let
+      inherit (lib) recurseIntoAttrs;
+    in recurseIntoAttrs {
       a = "a";
       b = "b";
       # Note: Other files/directories in `./test-data/c/` are ignored and can be
       # used by `package.nix`.
       c = "c";
-      my-namespace = {
+      my-namespace = recurseIntoAttrs {
         d = "d";
         e = "e";
         f = "f";
-        my-sub-namespace = {
+        my-sub-namespace = recurseIntoAttrs {
           g = "g";
           h = "h";
         };
