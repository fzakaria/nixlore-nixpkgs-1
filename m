From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: add "Organizing packages with callPackage" chapter
Date: Tue, 28 Nov 2023 17:06:21 +0000
Message-ID: <270696.patch.a772f1b8c153@nixpkgs.nixlore.dev>
In-Reply-To: <270696@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696/commits/a772f1b8c153fd569d173c922f70d593c3f054eb
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also improve `lib.makeScope` documentation.
---
 doc/using-nixpkgs.md            |  1 +
 doc/using/organizing.chapter.md | 96 +++++++++++++++++++++++++++++++++
 lib/customisation.nix           | 36 ++++++++++++-
 3 files changed, 131 insertions(+), 2 deletions(-)
 create mode 100644 doc/using/organizing.chapter.md

diff --git a/doc/using-nixpkgs.md b/doc/using-nixpkgs.md
index f850b2e83c28..5d94379f66e4 100644
--- a/doc/using-nixpkgs.md
+++ b/doc/using-nixpkgs.md
@@ -5,4 +5,5 @@ using/platform-support.chapter.md
 using/configuration.chapter.md
 using/overlays.chapter.md
 using/overrides.chapter.md
+using/organizing.chapter.md
 ```
diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
new file mode 100644
index 000000000000..5b4acf676530
--- /dev/null
+++ b/doc/using/organizing.chapter.md
@@ -0,0 +1,96 @@
+# Organizing packages with callPackage {#chap-organizing}
+
+You can use [`stdenv.mkDerivation`](#sec-using-stdenv) to build packages, but it quickly becomes cumbersome when managing more than a small handful of packages. Nixpkgs provides a number of tools to help build and manage large sets of packages which depend on each other or on the Nixpkgs package set.
+
+## callPackage {#sec-callpackage}
+
+`pkgs.callPackage` is a tool for filling function arguments with `pkgs` attributes. For instance, if you have a file `foo.nix`:
+
+```nix
+{
+  stdenv,
+  fetchurl,
+  zlib,
+}:
+stdenv.mkDerivation {
+  name = "libfoo-1.2.3";
+  src = fetchurl {
+    url = "http://example.org/libfoo-1.2.3.tar.bz2";
+    hash = "sha256-tWxU/LANbQE32my+9AXyt3nCT7NBVfJ45CX757EMT3Q=";
+  };
+  nativeBuildInputs = [zlib];
+}
+```
+
+Then `pkgs.callPackage ./foo.nix { }` is equivalent to `import ./foo.nix { inherit (pkgs) stdenv fetchurl zlib; }`. The second argument to `callPackage` can be used to override arguments or to specify extra arguments that aren't in Nixpkgs.
+
+Nixpkgs itself is built from many packages in different files, combined together with `callPackage` invocations.
+
+## makeScope {#sec-makescope}
+
+When you're building up a package set, you'll typically want your packages to depend on each other, like these two packages:
+
+```nix
+# my-cool-library.nix
+{
+  stdenv,
+}:
+stdenv.mkDerivation {
+  name = "my-cool-library-1.2.3";
+  # ...
+}
+```
+
+```nix
+# my-cool-program.nix
+{
+  stdenv,
+  my-cool-library,
+}:
+stdenv.mkDerivation {
+  name = "my-cool-program-1.2.3";
+  buildInputs = [my-cool-library];
+  # ...
+}
+```
+
+With `pkgs.callPackage`, we can compose a package set like this:
+
+```nix
+# The `rec` keyword is generally discouraged; read on for more.
+rec {
+  my-cool-library = pkgs.callPackage ./my-cool-library.nix { };
+  my-cool-program = pkgs.callPackage ./my-cool-program.nix { inherit my-cool-library; };
+}
+```
+
+This quickly becomes frustrating, so Nixpkgs provides a tool to extend `callPackage` with custom packages, [`lib.makeScope`](#function-library-lib.customisation.makeScope). A **scope** is a set of packages which can depend on each other.
+
+We can rewrite the previous example with `makeScope` like this, replacing `pkgs.callPackage` with `self.callPackage`:
+
+```nix
+lib.makeScope pkgs.newScope (self: {
+  my-cool-library = self.callPackage ./my-cool-library.nix { };
+  my-cool-program = self.callPackage ./my-cool-program.nix { };
+})
+# {
+#   my-cool-library = «derivation»;
+#   my-cool-program = «derivation»;
+#   newScope = «lambda»;
+#   overrideScope = «lambda»;
+#   packages = «lambda»;
+#   callPackage = «lambda»;
+# }
+```
+
+Because scopes are lazily evaluated, the package files can depend on each other by name.
+
+::: {.note}
+`pkgs.newScope` is used to construct the new scope's `callPackage` function. When `pkgs.newScope` is called with a set of extra arguments for `callPackage` to use, it returns a new [`callPackage` function](#sec-callpackage). `pkgs.newScope` is defined roughly like this:
+
+```nix
+newScope = extra: lib.callPackageWith (pkgs // extra)
+```
+
+The [`lib.extends`](#function-library-lib.fixedPoints.extends) fixed-point function is used to pass the newly constructed scope (`self`) to `newScope` while making the `callPackage` function produced by `newScope` available in `self` when the scope is being constructed.
+:::
diff --git a/lib/customisation.nix b/lib/customisation.nix
index dec1ab9f4faa..645026a3c6e0 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -149,7 +149,17 @@ rec {
     Type:
       callPackageWith :: AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a
   */
-  callPackageWith = autoArgs: fn: args:
+  callPackageWith =
+    # Extra arguments that should be passed to all packages.
+    # This is usually set to `pkgs` itself so that package names can be used as
+    # function arguments.
+    autoArgs:
+    # A function that produces a package, or a path to a file containing such a function.
+    # This function is called with arguments from `autoArgs` and `args`.
+    fn:
+    # Extra function arguments, to override argument values or supply values
+    # for arguments that aren't contained in `autoArgs`.
+    args:
     let
       f = if isFunction fn then fn else import fn;
       fargs = functionArgs f;
@@ -308,10 +318,32 @@ rec {
      provided by `newScope` and the set provides a `newScope` attribute
      which can form the parent scope for later package sets.
 
+     Example:
+       makeScope pkgs.newScope (self: {
+         myPackage = "my-package";
+       })
+       => { callPackage = ...; foo = "bar"; newScope = ...; overrideScope = ...; overrideScope' = ...; packages = ...; }
+
+       # Using `callPackage` to construct packages; note that `foo.nix` and
+       # `bar.nix` can depend on each other.
+       makeScope pkgs.newScope (self: {
+         foo = self.callPackage ./foo.nix { };
+         bar = self.callPackage ./bar.nix { };
+       })
+       => { foo = ...; bar = ...; ...}
+
      Type:
        makeScope :: (AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a) -> (AttrSet -> AttrSet) -> AttrSet
   */
-  makeScope = newScope: f:
+  makeScope =
+    # A scope creation function, typically `pkgs.newScope`, which is defined
+    # (almost like) `extra: callPackageWith (pkgs // extra)`.
+    #
+    # `newScope` is passed an AttrSet of new package definitions and returns a
+    # function with [`pkgs.callPackage`'s interface](#sec-callpackage).
+    newScope:
+    # Package set creation function
+    f:
     let self = f self // {
           newScope = scope: newScope (self // scope);
           callPackage = self.newScope {};
