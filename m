From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.genAttrs: make argument's order curry-friendly
Date: Fri, 21 Feb 2025 01:47:00 +0000
Message-ID: <383812.patch.ee9215669f80@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812/commits/ee9215669f800a4bced49c5a182cdc4e9b0a9b4a
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After [a little bit of discussion][discussion] in [the room][room], @mjm
came up with an idea for how to fix the uncommon order of arguments for
the `lib.genAttrs`.

Basically, if you look into the definition of any map-like function, it
has function (`lambda`) as its first argument, which enables currying.
Not `getAttrs` though.

Since the argument types are different, it's very easy to support both
correct and legacy order of arguments. This way we can have a better API
while not breaking anyone's config.

[room]: https://matrix.to/#/#users:nixos.org
[discussion]: https://matrix.to/#/!RRerllqmbATpmbJgCn:nixos.org/$oBX_RthIkxKX3Fr4Wwbn8GxvuBPaW9I6y1EPy87wrIM

Co-authored-by: Matt Moriarity matt@mattmoriarity.com
---
 flake.nix               |  2 +-
 lib/attrsets.nix        | 29 ++++++++++++++++++++++-------
 lib/derivations.nix     |  2 +-
 lib/fetchers.nix        |  4 ++--
 lib/path/tests/prop.nix |  2 +-
 lib/tests/misc.nix      | 11 +++++++++++
 6 files changed, 38 insertions(+), 12 deletions(-)

diff --git a/flake.nix b/flake.nix
index 83ae9decf803..ac0837a665ad 100644
--- a/flake.nix
+++ b/flake.nix
@@ -8,7 +8,7 @@
       libVersionInfoOverlay = import ./lib/flake-version-info.nix self;
       lib = (import ./lib).extend libVersionInfoOverlay;
 
-      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
+      forAllSystems = f: lib.genAttrs f lib.systems.flakeExposed;
 
       jobs = forAllSystems (system: import ./pkgs/top-level/release.nix {
         nixpkgs = self;
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 180c585961d7..20d71cc5cb8a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -573,7 +573,7 @@ rec {
   */
   getAttrs =
     names:
-    attrs: genAttrs names (name: attrs.${name});
+    attrs: genAttrs (name: attrs.${name}) names;
 
   /**
     Collect each attribute named `attr` from a list of attribute
@@ -1213,18 +1213,31 @@ rec {
     Generate an attribute set by mapping a function over a list of
     attribute names.
 
+    :::{.warning}
+    Due to some legacy reasons, this function took function as the second
+    argument, which makes currying impossible and is just not consistent with
+    how other map-like functions are defined. Currently, the argument order is
+    currying-friendly, but to not introduce a breaking change, the legacy
+    argument order is also valid thanks to the different argument types.
+    :::
 
     # Inputs
 
+    `f`
+
+    : A function, given the name of the attribute, returns the attribute's value.
+
     `names`
 
     : Names of values in the resulting attribute set.
 
-    `f`
+    # Type
 
-    : A function, given the name of the attribute, returns the attribute's value.
+    ```
+    genAttrs :: (String -> Any) -> [ String ] -> AttrSet
+    ```
 
-    # Type
+    Legacy argument order:
 
     ```
     genAttrs :: [ String ] -> (String -> Any) -> AttrSet
@@ -1235,16 +1248,18 @@ rec {
     ## `lib.attrsets.genAttrs` usage example
 
     ```nix
-    genAttrs [ "foo" "bar" ] (name: "x_" + name)
+    genAttrs (name: "x_" + name) [ "foo" "bar" ]
     => { foo = "x_foo"; bar = "x_bar"; }
     ```
 
     :::
   */
   genAttrs =
-    names:
     f:
-    listToAttrs (map (n: nameValuePair n (f n)) names);
+    names:
+    if builtins.typeOf f == "lambda"
+    then listToAttrs (map (n: nameValuePair n (f n)) names)
+    else listToAttrs (map (n: nameValuePair n (names n)) f);
 
 
   /**
diff --git a/lib/derivations.nix b/lib/derivations.nix
index 3a8c683da3c0..14f68239d6ec 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -166,7 +166,7 @@ in
       # `lazyDerivation` caller knew a shortcut, be taken from there.
       meta = args.meta or checked.meta;
     }
-    // genAttrs outputs (outputName: checked.${outputName})
+    // genAttrs (outputName: checked.${outputName}) outputs
     // passthru;
 
   /**
diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index dc6d8f137cb3..0f067b49e488 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -3,7 +3,7 @@
 let
   commonH = hashTypes: rec {
     hashNames = [ "hash" ] ++ hashTypes;
-    hashSet = lib.genAttrs hashNames (lib.const { });
+    hashSet = lib.genAttrs (lib.const { }) hashNames;
   };
 
   fakeH = {
@@ -193,7 +193,7 @@ rec {
     }:
     fetcher:
     let
-      inherit (lib.attrsets) genAttrs intersectAttrs removeAttrs;
+      inherit (lib.attrsets) intersectAttrs removeAttrs;
       inherit (lib.trivial) const functionArgs setFunctionArgs;
 
       inherit (commonH hashTypes) hashSet;
diff --git a/lib/path/tests/prop.nix b/lib/path/tests/prop.nix
index b4fa355e9525..8b8d242bdc18 100644
--- a/lib/path/tests/prop.nix
+++ b/lib/path/tests/prop.nix
@@ -57,4 +57,4 @@ let
     if tryOnce.success then tryOnce.value else "";
 
 in
-lib.genAttrs strings normaliseAndCheck
+lib.genAttrs normaliseAndCheck strings
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 498f9064d2ff..316fd056ccbf 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -58,6 +58,7 @@ let
     foldr
     functionArgs
     generators
+    genAttrs
     genList
     getExe
     getExe'
@@ -1161,6 +1162,16 @@ runTests {
     };
   };
 
+  testGenAttrs = {
+    expr = genAttrs (name: "x_" + name) [ "foo" "bar" ];
+    expected = { foo = "x_foo"; bar = "x_bar"; };
+  };
+
+  testGenAttrsLegacyArgumentOrder = {
+    expr = genAttrs [ "foo" "bar" ] (name: "x_" + name);
+    expected = { foo = "x_foo"; bar = "x_bar"; };
+  };
+
   # code from example
   testFoldlAttrs = {
     expr = {
