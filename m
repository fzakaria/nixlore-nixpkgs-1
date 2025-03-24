From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lib.packagesFromDirectoryRecursive: hoist `processDir` out of the lambda
Date: Mon, 24 Mar 2025 18:03:53 +0000
Message-ID: <392800.patch.6cc285d6131f@nixpkgs.nixlore.dev>
In-Reply-To: <392800@nixpkgs.nixlore.dev>
References: <392800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392800/commits/6cc285d6131f1b84d46c06827548f6818a5f7361
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug preventing `recurseIntoDirectory` from changing the `directory` argument.

Moreover, `processDir` now cannot capture arguments from the `packagesFromDirectoryRecursive` call,
entirely preventing this class of bug from reoccurring should new parameters be added etc.
---
 lib/filesystem.nix | 64 ++++++++++++++++++++++++++++++----------------
 1 file changed, 42 insertions(+), 22 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index afc8468730cf..a3abab391d2a 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -396,6 +396,45 @@ in
     let
       inherit (lib) concatMapAttrs id makeScope recurseIntoAttrs removeSuffix;
       inherit (lib.path) append;
+
+      # Generate an attrset corresponding to a given directory.
+      # This function is outside `packagesFromDirectoryRecursive`'s lambda expression,
+      #  to prevent accidentally using its parameters.
+      processDir = { callPackage, directory, ... }@args:
+        concatMapAttrs (name: type:
+          # for each directory entry
+          let path = append directory name; in
+          if type == "directory" then {
+            # recurse into directories
+            "${name}" = packagesFromDirectoryRecursive (args // {
+              directory = path;
+            });
+          } else if type == "regular" && hasSuffix ".nix" name then {
+            # call .nix files
+            "${removeSuffix ".nix" name}" = callPackage path {};
+          } else if type == "regular" then {
+            # ignore non-nix files
+          } else throw ''
+            lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
+          ''
+        ) (builtins.readDir directory);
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
@@ -403,7 +442,7 @@ in
       # recurseIntoDirectory can modify the function used when processing directory entries; see nixdoc above
       recurseIntoDirectory ?
         if args ? newScope then
-          # `processDir` is the same function as defined below,
+          # `processDir` is the same function as defined above
           # `args` are the arguments passed to (this recursive call of) `packagesFromDirectoryRecursive`
           processDir: { newScope, ... }@args:
             # Create a new scope and mark it `recurseForDerivations`.
@@ -428,25 +467,6 @@ in
     if pathExists defaultPath then
       # if `${directory}/package.nix` exists, call it directly
       callPackage defaultPath {}
-    else let
-      processDir = { callPackage, ... }@newArgs:
-        concatMapAttrs (name: type:
-          # otherwise, for each directory entry
-          let path = append directory name; in
-          if type == "directory" then {
-            # recurse into directories
-            "${name}" = packagesFromDirectoryRecursive (newArgs // {
-              directory = path;
-            });
-          } else if type == "regular" && hasSuffix ".nix" name then {
-            # call .nix files
-            "${removeSuffix ".nix" name}" = callPackage path {};
-          } else if type == "regular" then {
-            # ignore non-nix files
-          } else throw ''
-            lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
-          ''
-        ) (builtins.readDir directory);
-      in
-        recurseIntoDirectory processDir args;
+    else
+      recurseIntoDirectory processDir args;
 }
