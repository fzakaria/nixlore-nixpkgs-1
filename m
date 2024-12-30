From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 15:17:10 +0000
Message-ID: <369421.patch.6153dc4a0508@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421/commits/6153dc4a0508e30138054e8df5d812f0be400462
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 37 +++++++++++++++++++------------------
 lib/tests/misc.nix | 34 ++++++++++++++++++----------------
 2 files changed, 37 insertions(+), 34 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index fca39797c3ca..40d89cfb9d7b 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -433,23 +433,24 @@ in
     if pathExists defaultPath then
       # if `${directory}/package.nix` exists, call it directly
       callPackage defaultPath { }
-    else recurseIntoAttrs (
-      if args ? newScope then
-        # Create a new scope, letting the packages refer to each other.
-        # See:
-        #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
-        #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
-        makeScope newScope (
-          self:
-          # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
-          processDir (
-            args
-            // {
-              inherit (self) callPackage newScope;
-            }
+    else
+      recurseIntoAttrs (
+        if args ? newScope then
+          # Create a new scope, letting the packages refer to each other.
+          # See:
+          #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
+          #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
+          makeScope newScope (
+            self:
+            # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
+            processDir (
+              args
+              // {
+                inherit (self) callPackage newScope;
+              }
+            )
           )
-        )
-      else
-        processDir args
-    );
+        else
+          processDir args
+      );
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index b664d47effab..d2c75ec50d92 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3913,24 +3913,26 @@ runTests {
       callPackage = path: overrides: import path overrides;
       directory = ./packages-from-directory/plain;
     };
-    expected = let
-      inherit (lib) recurseIntoAttrs;
-    in recurseIntoAttrs {
-      a = "a";
-      b = "b";
-      # Note: Other files/directories in `./test-data/c/` are ignored and can be
-      # used by `package.nix`.
-      c = "c";
-      my-namespace = recurseIntoAttrs {
-        d = "d";
-        e = "e";
-        f = "f";
-        my-sub-namespace = recurseIntoAttrs {
-          g = "g";
-          h = "h";
+    expected =
+      let
+        inherit (lib) recurseIntoAttrs;
+      in
+      recurseIntoAttrs {
+        a = "a";
+        b = "b";
+        # Note: Other files/directories in `./test-data/c/` are ignored and can be
+        # used by `package.nix`.
+        c = "c";
+        my-namespace = recurseIntoAttrs {
+          d = "d";
+          e = "e";
+          f = "f";
+          my-sub-namespace = recurseIntoAttrs {
+            g = "g";
+            h = "h";
+          };
         };
       };
-    };
   };
 
   # Check that `packagesFromDirectoryRecursive` can process a directory with a
