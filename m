From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] squash! lib.packagesFromDirectoryRecursive: hoist `processDir` out of the lambda
Date: Thu, 28 Nov 2024 21:56:18 +0000
Message-ID: <359984.patch.d742f77521a8@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/d742f77521a8fdf2007c8ea0ee26b3ac174f9235
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also hoisted the default `recurseIntoDirectory`, as requested during review
---
 lib/filesystem.nix | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 7443c87b8129..e60cb4c0ba96 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -454,6 +454,23 @@ in
             lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
           ''
         ) (builtins.readDir directory);
+
+      defaultRecurse = processDir: args:
+        if args ? newScope then
+          # Create a new scope and mark it `recurseForDerivations`.
+          # This lets the packages refer to each other.
+          # See:
+          #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
+          #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
+          recurseIntoAttrs (makeScope args.newScope (self:
+            # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
+            processDir (args // {
+              inherit (self) callPackage newScope;
+            })
+          ))
+        else
+          processDir args
+      ;
     in
     {
       callPackage,
@@ -462,25 +479,7 @@ in
       # recurseIntoDirectory can modify the function used when processing directory entries
       #  and recurseArgs can (optionally) hold data for its use ; see function documentation
       recurseArgs ? throw "lib.packagesFromDirectoryRecursive: recurseArgs wasn't passed in args",
-      recurseIntoDirectory ?
-        if args ? newScope then
-          # `processDir` is the same function as defined above
-          # `args` are the arguments passed to (this recursive call of) `packagesFromDirectoryRecursive`
-          processDir: { newScope, ... }@args:
-            # Create a new scope and mark it `recurseForDerivations`.
-            # This lets the packages refer to each other.
-            # See:
-            #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
-            #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
-            recurseIntoAttrs (makeScope newScope (self:
-              # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
-              processDir (args // {
-                inherit (self) callPackage newScope;
-              })
-            ))
-        else
-          # otherwise, no modification is necessary
-          id,
+      recurseIntoDirectory ? defaultRecurse,
     }@args:
     let
       defaultPath = append directory "package.nix";
