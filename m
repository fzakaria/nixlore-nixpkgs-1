From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] lib.packagesFromDirectoryRecursive: drop open recursion from API surface
Date: Thu, 28 Nov 2024 21:56:19 +0000
Message-ID: <359984.patch.22feb4cc023d@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/22feb4cc023d62cce81cb3020264c588ee027404
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 36 ++++++++++++++----------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index e60cb4c0ba96..39cfd809f758 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -454,32 +454,11 @@ in
             lib.filesystem.packagesFromDirectoryRecursive: Unsupported file type ${type} at path ${toString path}
           ''
         ) (builtins.readDir directory);
-
-      defaultRecurse = processDir: args:
-        if args ? newScope then
-          # Create a new scope and mark it `recurseForDerivations`.
-          # This lets the packages refer to each other.
-          # See:
-          #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
-          #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
-          recurseIntoAttrs (makeScope args.newScope (self:
-            # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
-            processDir (args // {
-              inherit (self) callPackage newScope;
-            })
-          ))
-        else
-          processDir args
-      ;
     in
     {
       callPackage,
       newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",
       directory,
-      # recurseIntoDirectory can modify the function used when processing directory entries
-      #  and recurseArgs can (optionally) hold data for its use ; see function documentation
-      recurseArgs ? throw "lib.packagesFromDirectoryRecursive: recurseArgs wasn't passed in args",
-      recurseIntoDirectory ? defaultRecurse,
     }@args:
     let
       defaultPath = append directory "package.nix";
@@ -487,6 +466,19 @@ in
     if pathExists defaultPath then
       # if `${directory}/package.nix` exists, call it directly
       callPackage defaultPath {}
+    else if args ? newScope then
+      # Create a new scope and mark it `recurseForDerivations`.
+      # This lets the packages refer to each other.
+      # See:
+      #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
+      #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
+      recurseIntoAttrs (makeScope args.newScope (self:
+        # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
+        processDir (args // {
+          inherit (self) callPackage newScope;
+        })
+      ))
     else
-      recurseIntoDirectory processDir args;
+      processDir args
+  ;
 }
