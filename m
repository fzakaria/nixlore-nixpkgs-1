From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] lib.packagesFromDirectoryRecursive: hoist `processDir` out of the lambda
Date: Thu, 28 Nov 2024 21:56:11 +0000
Message-ID: <359984.patch.1ca4a58a3b8e@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/1ca4a58a3b8e33447a2c892ce62abffd3e95e36e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug preventing `recurseIntoDirectory` from changing the `directory` argument.

Moreover, `processDir` now cannot capture arguments from the `packagesFromDirectoryRecursive` call,
entirely preventing this class of bug from reoccurring should new parameters be added etc.
---
 lib/filesystem.nix | 47 ++++++++++++++++++++++++----------------------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index afc8468730cf..5453160a1846 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -396,6 +396,28 @@ in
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
     in
     {
       callPackage,
@@ -403,7 +425,7 @@ in
       # recurseIntoDirectory can modify the function used when processing directory entries; see nixdoc above
       recurseIntoDirectory ?
         if args ? newScope then
-          # `processDir` is the same function as defined below,
+          # `processDir` is the same function as defined above
           # `args` are the arguments passed to (this recursive call of) `packagesFromDirectoryRecursive`
           processDir: { newScope, ... }@args:
             # Create a new scope and mark it `recurseForDerivations`.
@@ -428,25 +450,6 @@ in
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
