From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Thu, 28 Nov 2024 21:56:08 +0000
Message-ID: <359984.patch.03968c43afa8@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/03968c43afa80fa6c215dfbee050f5c54f7245d8
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix                            | 75 ++++++++++---------
 nixos/doc/manual/redirects.json               |  3 +
 .../manual/release-notes/rl-2505.section.md   |  4 +
 3 files changed, 47 insertions(+), 35 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 5dfdde85b9d2..866eff710a20 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -306,11 +306,12 @@ in
     # Type
 
     ```
-    packagesFromDirectoryRecursive :: {
+    packagesFromDirectoryRecursive :: (args :: {
       callPackage :: Path -> {} -> a,
       directory :: Path,
+      recurseIntoDirectory? :: (args -> AttrSet) -> args -> AttrSet,
       ...
-    } -> AttrSet
+    }) -> AttrSet
     ```
 
     # Inputs
@@ -322,6 +323,10 @@ in
     `directory`
     : The directory to read package files from.
 
+    `recurseIntoDirectory`
+    : This argument is applied to the function which processes directories.
+    : Equivalently, this function takes `processDir` and `args`, and can modify arguments passed to `processDir`
+      (same as above) before calling it, as well as modify its output (which is then returned by `recurseIntoDirectory`).
 
     # Examples
     :::{.example}
@@ -342,12 +347,16 @@ in
     ::::{.example}
     ## Create a scope for the nix files found in a directory
     ```nix
-    lib.makeScope pkgs.newScope (
-      self: packagesFromDirectoryRecursive {
-        inherit (self) callPackage;
-        directory = ./my-packages;
-      }
-    )
+    packagesFromDirectoryRecursive {
+      inherit (pkgs) callPackage newScope;
+      recurseIntoDirectory = f: { newScope, ... }@args:
+        lib.recurseIntoAttrset (lib.makeScope newScope (self:
+          f (args // {
+            inherit (self) callPackage newScope;
+          })
+        ));
+      directory = ./my-packages;
+    }
     => { ... }
     ```
 
@@ -366,22 +375,15 @@ in
     :::{.note}
     `a.nix` cannot directly take as inputs packages defined in a child directory, such as `b1`.
     :::
-
-    :::{.warning}
-    As of now, `lib.packagesFromDirectoryRecursive` cannot create nested scopes for sub-directories.
-
-    In particular, files under `b/` can only require (as inputs) other files under `my-packages`,
-    but not to those in the same directory, nor those in a parent directory; e.g, `b2.nix` cannot directly
-    require `b1`.
-    :::
     ::::
   */
   packagesFromDirectoryRecursive =
     {
       callPackage,
       directory,
+      recurseIntoDirectory ? lib.id,
       ...
-    }:
+    }@args:
     let
       inherit (lib) concatMapAttrs removeSuffix;
       inherit (lib.path) append;
@@ -390,22 +392,25 @@ in
     if pathExists defaultPath then
       # if `${directory}/package.nix` exists, call it directly
       callPackage defaultPath {}
-    else concatMapAttrs (name: type:
-      # otherwise, for each directory entry
-      let path = append directory name; in
-      if type == "directory" then {
-        # recurse into directories
-        "${name}" = packagesFromDirectoryRecursive {
-          inherit callPackage;
-          directory = path;
-        };
-      } else if type == "regular" && hasSuffix ".nix" name then {
-        # call .nix files
-        "${removeSuffix ".nix" name}" = callPackage path {};
-      } else if type == "regular" then {
-        # ignore non-nix files
-      } else throw ''
-        lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
-      ''
-    ) (builtins.readDir directory);
+    else let
+      f = { callPackage, ... }@newArgs:
+        concatMapAttrs (name: type:
+          # otherwise, for each directory entry
+          let path = append directory name; in
+          if type == "directory" then {
+            # recurse into directories
+            "${name}" = packagesFromDirectoryRecursive (newArgs // {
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
+      in
+        recurseIntoDirectory f args;
 }
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 428dbdcc54c2..fb27dde0ffec 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -149,6 +149,9 @@
   "sec-changing-config": [
     "index.html#sec-changing-config"
   ],
+  "sec-release-25.05-lib-notable-changes": [
+    "release-notes.html#sec-release-25.05-lib-notable-changes"
+  ],
   "sec-upgrading": [
     "index.html#sec-upgrading"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 39e75a30446e..c711a9644119 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -310,3 +310,7 @@
 - Structure of the `functor` of some types has changed. `functor` is an implementation detail and should not be relied upon. If you did rely on it let us know in this [PR](https://github.com/NixOS/nixpkgs/pull/363565).
   - [`lib.types.enum`](https://nixos.org/manual/nixos/unstable/#sec-option-types-basic): Previously the `functor.payload` was the list of enum values directly. Now it is an attribute set containing the values in the `values` attribute.
   - [`lib.types.separatedString`](https://nixos.org/manual/nixos/unstable/#sec-option-types-string): Previously the `functor.payload` was the seperator directly. Now it is an attribute set containing the seperator in the `sep` attribute.
+
+### Other notable changes {#sec-release-25.05-lib-notable-changes}
+
+- `lib.packagesFromDirectoryRecursive` can now construct nested scopes matching the directory tree passed as input.
