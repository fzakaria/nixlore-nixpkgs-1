From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] move examples to a common section
Date: Fri, 08 Mar 2024 02:45:47 +0000
Message-ID: <294194.patch.01601f0591c0@nixpkgs.nixlore.dev>
In-Reply-To: <294194@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194/commits/01601f0591c043ebaa4f5ef7e7cedd972fd0412f
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 65 +++++++++++++++++++++++--------------------
 1 file changed, 35 insertions(+), 30 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index fa7c1d331b62..c6ed3e3e25d4 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -308,35 +308,7 @@ rec {
 
   /**
     Make an attribute set (a "scope") from functions that take arguments from that same attribute set.
-
-    :::{#ex-makeScope .example}
-    # Create an interdependent package set based on the scope of `pkgs`
-
-    The functions in `foo.nix` and `bar.nix` can depend on each other, in the sense that `foo.nix` can contain a function that expects `bar` as an attribute in its argument.
-
-    ```nix
-    let
-      pkgs = import <nixpkgs> { };
-    in
-    pkgs.lib.makeScope pkgs.newScope (self: {
-      foo = self.callPackage ./foo.nix { };
-      bar = self.callPackage ./bar.nix { };
-    })
-    ```
-
-    evaluates to
-
-    ```nix
-    {
-      callPackage = «lambda»;
-      newScope = «lambda»;
-      overrideScope = «lambda»;
-      packages = «lambda»;
-      foo = «derivation»;
-      bar = «derivation»;
-    }
-    ```
-    :::
+    See [](#ex-makeScope) for how to use it.
 
     # Inputs
 
@@ -344,7 +316,7 @@ rec {
 
        A function that takes an attribute set `attrs` and returns what ends up as `callPackage` in the output.
 
-       Typical values are `callPackageWith` or `(makeScope callPackageWith f).newScope`.
+       Typical values are `callPackageWith` or the output attribute `newScope`.
 
     2. `f` (`AttrSet -> AttrSet`)
 
@@ -374,6 +346,8 @@ rec {
 
       All such functions `p` will be called with the same value for `attrs`.
 
+      See [](#ex-makeScope-callPackage) for how to use it.
+
     - `newScope` (`AttrSet -> scope`)
 
       Takes an attribute set `attrs` and returns a scope that extends the original scope.
@@ -391,6 +365,37 @@ rec {
 
       The final values returned by `f`.
 
+    # Examples
+
+    :::{#ex-makeScope .example}
+    # Create an interdependent package set on top of `pkgs`
+
+    The functions in `foo.nix` and `bar.nix` can depend on each other, in the sense that `foo.nix` can contain a function that expects `bar` as an attribute in its argument.
+
+    ```nix
+    let
+      pkgs = import <nixpkgs> { };
+    in
+    pkgs.lib.makeScope pkgs.newScope (self: {
+      foo = self.callPackage ./foo.nix { };
+      bar = self.callPackage ./bar.nix { };
+    })
+    ```
+
+    evaluates to
+
+    ```nix
+    {
+      callPackage = «lambda»;
+      newScope = «lambda»;
+      overrideScope = «lambda»;
+      packages = «lambda»;
+      foo = «derivation»;
+      bar = «derivation»;
+    }
+    ```
+    :::
+
     :::{#ex-makeScope-callPackage .example}
     # Using `callPackage` from a scope
 
