From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] fixup! lib.packagesFromDirectoryRecursive: drop open recursion from API surface
Date: Thu, 28 Nov 2024 21:56:20 +0000
Message-ID: <359984.patch.25c495e61c88@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/25c495e61c88ec9c35c200843ea61254f67de331
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 59 +---------------------------------------------
 1 file changed, 1 insertion(+), 58 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 39cfd809f758..bf34e3c603ba 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -311,8 +311,6 @@ in
       callPackage :: Path -> {} -> a,
       newScope? :: AttrSet -> scope,
       directory :: Path,
-      recurseIntoDirectory? :: (args -> AttrSet) -> args -> AttrSet,
-      recurseArgs? :: Any
     }) -> AttrSet
     ```
 
@@ -323,36 +321,13 @@ in
       It is typically the `callPackage` function, taken from either `pkgs` or a new scope corresponding to the `directory`.
 
     `newScope`
-    : If present, this function is used by the default `recurseIntoDirectory` to generate a new scope.
+    : If present, this function is used when recursing into a directory, to generate a new scope.
       The arguments are updated with the scope's `callPackage` and `newScope` functions, so packages can require
       anything in their scope, or in an ancestor of their scope.
-      This argument has no effect when `recurseIntoDirectory` is provided.
 
     `directory`
     : The directory to read package files from.
 
-    `recurseIntoDirectory`
-    : This argument is applied to the function which processes directories.
-    : Equivalently, this function takes `processDir` and `args`, and can modify arguments passed to `processDir`
-      (same as above) before calling it, as well as modify its output (which is then returned by `recurseIntoDirectory`).
-
-      :::{.note}
-      When `newScope` is set, the default `recurseIntoDirectory` is equivalent to:
-      ```nix
-      processDir: { newScope, ... }@args:
-        # create a new scope and mark it `recurseForDerivations`
-        lib.recurseIntoAttrs (lib.makeScope newScope (self:
-          # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
-          processDir (args // {
-            inherit (self) callPackage newScope;
-          })
-        ))
-      ```
-      :::
-
-    `recurseArgs`
-    : Optional argument, which can be hold data used by `recurseIntoDirectory`
-
     # Examples
     :::{.example}
     ## Basic use of `lib.packagesFromDirectoryRecursive`
@@ -395,38 +370,6 @@ in
     `a.nix` cannot directly take as inputs packages defined in a child directory, such as `b1`.
     :::
     ::::
-
-    :::{.example}
-    ## Mark with `recurseIntoAttrs` when recursing into a directory
-    ```nix
-    packagesFromDirectoryRecursive {
-      inherit (pkgs) callPackage;
-      directory = ./my-packages;
-
-      recurseIntoDirectory = processDir: args: lib.recurseIntoAttrs (processDir args);
-    }
-    ```
-    :::
-
-    :::{.example}
-    ## Express custom recursion behaviour with `recurseIntoDirectory`
-    For instance, only mark attrsets produced by `packagesFromDirectoryRecursive` with `recurseForDerivations`
-    if they (transitively) contain derivations.
-
-    ```nix
-    packagesFromDirectoryRecursive {
-      inherit (pkgs) callPackage;
-      directory = ./my-packages;
-
-      recurseIntoDirectory = processDir: args: let
-        result = processDir args;
-      in result // {
-        recurseForDerivations =
-          lib.any (child: lib.isDerivation child || child.recurseForDerivations or false) result;
-      };
-    }
-    ```
-    :::
   */
   packagesFromDirectoryRecursive =
     let
