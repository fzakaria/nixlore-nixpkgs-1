From: =?utf-8?q?Sebasti=C3=A1n_Zavala_Villag=C3=B3mez?= <sebaszv@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets: add `flattenAttrs` function
Date: Sat, 09 Nov 2024 23:12:13 +0000
Message-ID: <354874.patch.4000c16495bb@nixpkgs.nixlore.dev>
In-Reply-To: <354874@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874/commits/4000c16495bb3e15d3849890a18c0827a5b583bc
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lib.attrsets.flattenAttrs`:
> Flatten an attribute set to the bottom name and value pairs as
> one singular final attribute set, stripping everything else
> above.
>
> In a few words, this does what `lib.lists.flatten` does, but for
> attribute sets, rather than lists.

Attribute sets are useful for structuring code, with attribute
names serving as labels, rather than relying on comments.

One example would be when working defining `environment.shellAliases.`

```nix
environment.shellAliases =
  let
    aliases = {
      fd.f = "fd --hidden --no-ignore";

      lsd = {
        ls = {
          lc = "lsd --almost-all";

          lci = "lsd --almost-all --inode";

          lac = "lsd --all";
          lca = "lsd --all";

        };
        tree = {
          tc = "lsd --almost-all --ignore-glob .git --tree";

          tcd = "lsd --almost-all --ignore-glob .git --tree --depth";

          tci = "lsd --all --ignore-glob .git --inode --tree";
          tic = "lsd --all --ignore-glob .git --inode --tree";

          tcid = "lsd --all --ignore-glob .git --inode --tree --depth";
          ticd = "lsd --all --ignore-glob .git --inode --tree --depth";
        };
      };

      ripgrep = {
        r = "rg --glob='!.git'";
        rh = "rg --glob='!.git' --hidden";
        rhn = "rg --glob='!.git' --hidden --no-ignore";
        rhnn = "rg --hidden --no-ignore";
      };
    };
  in
    flattenAttrs aliases;
```

Here, the aliases are categorized by the binary that is being aliased.
The `lsd` set also has another subsection layer for `ls` and `tree`.
Comments could be used, but an in-code approach is better, especially
when the attribute set is large and not just a brief example like
what is shown here. This allows for inspection using
Nix directly along with any other transformations that are desired.

`environment.shellAliases` only takes one attribute set with direct
string name-value pairs. `flattenAttrs` will strip the "labels" and
return only the bottom level across the passed attribute set, being
equivalent to:

```nix
environment.shellAliases = {
  # fd
  f = "fd --hidden --no-ignore";

  # lsd - ls
  lc = "lsd --almost-all";

  lci = "lsd --almost-all --inode";

  lac = "lsd --all";
  lca = "lsd --all";

  # lsd - tree
  tc = "lsd --almost-all --ignore-glob .git --tree";

  tcd = "lsd --almost-all --ignore-glob .git --tree --depth";

  tci = "lsd --all --ignore-glob .git --inode --tree";
  tic = "lsd --all --ignore-glob .git --inode --tree";

  tcid = "lsd --all --ignore-glob .git --inode --tree --depth";
  ticd = "lsd --all --ignore-glob .git --inode --tree --depth";

  # ripgrep
  r = "rg --glob='!.git'";
  rh = "rg --glob='!.git' --hidden";
  rhn = "rg --glob='!.git' --hidden --no-ignore";
  rhnn = "rg --hidden --no-ignore";
};
```

This brings the usefulness of `lib.lists.flatten` to attribute
sets. This doesn't conflict with nor modify any existing
implementations, this is an addition, so this change should be safe.
---
 lib/attrsets.nix                              | 48 +++++++++++++++++++
 lib/default.nix                               |  2 +-
 lib/tests/misc.nix                            | 38 +++++++++++++++
 .../manual/release-notes/rl-2411.section.md   |  2 +
 4 files changed, 89 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3001e4ec93b5..6d5f2105bf4f 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -823,6 +823,54 @@ rec {
         ) a (attrNames n)
     ) {} list_of_attrs;
 
+  /**
+    Flatten an attribute set to the bottom name and value pairs as
+    one singular final attribute set, stripping everything else
+    above.
+
+    In a few words, this does what `lib.lists.flatten` does, but for
+    attribute sets, rather than lists.
+
+
+    # Inputs
+
+    `attrs`
+
+    : The top-level attribute set to flatten.
+
+    # Type
+
+    ```
+    flattenAttrs :: AttrSet -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.flattenAttrs` usage example
+
+    ```nix
+    flattenAttrs { a.b.c.d = "e"; one.two.three.four.five = 6; foo.bar = null; }
+    => { d = "e"; five = 6; bar = null; }
+    ```
+
+    :::
+  */
+  flattenAttrs = attrs:
+    let
+      op = acc: n:
+        let
+          v = attrs.${n};
+          x =
+            if (lib.isAttrs v)
+            then flattenAttrs v
+            else { ${n} = v; };
+        in
+        acc // x;
+    in
+    lib.foldl'
+      op
+      {}
+      (lib.attrNames attrs);
 
   /**
     Recursively collect sets that verify a given predicate named `pred`
diff --git a/lib/default.nix b/lib/default.nix
index aff1df150f13..068e90200422 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -83,7 +83,7 @@ let
       toExtension;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrNames attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
+      filterAttrsRecursive foldlAttrs foldAttrs flattenAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList attrsToList concatMapAttrs mapAttrsRecursive
       mapAttrsRecursiveCond genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 72b3d630b8da..9356f5b21aa0 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -51,6 +51,7 @@ let
     fix
     fold
     foldAttrs
+    flattenAttrs
     foldl
     foldl'
     foldlAttrs
@@ -894,6 +895,43 @@ runTests {
     expected = { a = [ 2 3 ]; b = [7]; c = [8];};
   };
 
+  testFlattenAttrs = {
+    expr = flattenAttrs {
+        a.b.c.d = "e";
+        one.two.three.four.five = 6;
+        foo.bar = null;
+        yes.no.maybe = true;
+      };
+    expected = {
+      d = "e";
+      five = 6;
+      bar = null;
+      maybe = true;
+    };
+  };
+
+  testFlattenAttrsEmptyAttrs = {
+    expr = flattenAttrs { };
+    expected = { };
+  };
+
+  testFlattenAttrsRecAttrs = {
+    expr = flattenAttrs rec {
+        a.b.c.d = "e";
+        one.two.three.four.five = 6;
+        foo.bar = null;
+        yes.no.maybe = true;
+        f = a;
+        seven = one.two.three.four;
+      };
+    expected = {
+      d = "e";
+      five = 6;
+      bar = null;
+      maybe = true;
+    };
+  };
+
   testListCommonPrefixExample1 = {
     expr = lists.commonPrefix [ 1 2 3 4 5 6 ] [ 1 2 4 8 ];
     expected = [ 1 2 ];
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 49e981355581..e363e34c6e83 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -850,6 +850,8 @@
 - `services.localtimed.enable = true` will now set `time.timeZone = null`.
   This is to avoid silently shadowing a user's explicitly defined timezone without recognition on the user's part.
 
+- Function `flattenAttrs` was added to `lib.attrsets` for extracting the bottom name-value pairs of an attribute set.
+
 - `qgis` and `qgis-ltr` are now built without `grass` by default. `grass` support can be enabled with `qgis.override { withGrass = true; }`.
 
 ## Detailed Migration Information {#sec-release-24.11-migration}
