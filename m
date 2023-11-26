From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/attrsets: add genAttrs'
Date: Sun, 26 Nov 2023 12:25:14 +0000
Message-ID: <270127.patch.7bbba3ffda2c@nixpkgs.nixlore.dev>
In-Reply-To: <270127@nixpkgs.nixlore.dev>
References: <270127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270127/commits/7bbba3ffda2c9dc5f674e01ce169b1b56d6fce5d
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 14 ++++++++++++++
 lib/tests/misc.nix |  7 +++++++
 2 files changed, 21 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index bf6c90bf1be6..afb8362f0de1 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -651,6 +651,20 @@ rec {
     f:
     listToAttrs (map (n: nameValuePair n (f n)) names);
 
+  /* Generate an attribute set by mapping over a list of items
+     Taking two functions, one to apply for the name and one to
+     apply for the value of the attribute set.
+
+    Example:
+       genAttrs' [ {a = 2; b.c = "a" } {a = 1; b.c = "b"} ]
+          (i: i.b.c) (i: i.a)
+       => { a = 2; b = 1; }
+
+    Type:
+      genAttrs' :: [ a ] -> (a -> String) -> (a -> Any) -> AttrSet
+  */
+  genAttrs' = items: f: g:
+    listToAttrs (map (i: nameValuePair (f i) (g i)) items);
 
   /* Check whether the argument is a derivation. Any set with
      `{ type = "derivation"; }` counts as a derivation.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 137f06c4e7d3..033ac4409197 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -789,6 +789,13 @@ runTests {
     expr = attrsets.genAttrs [ "foo" "bar" ] (name: "${name}123");
     expected = { foo = "foo123"; bar = "bar123"; };
   };
+  testGenAttrsPrime = {
+    expr = attrsets.genAttrs' [ { foo = "a"; bar = "b"; } { foo = "c"; bar = "d"; } ] (x: x.foo) (x: "${toString x.foo}${toString x.bar}");
+    expected = {
+      a = "ab";
+      c = "cd";
+    };
+  };
 
   testMergeAttrsListExample1 = {
     expr = attrsets.mergeAttrsList [ { a = 0; b = 1; } { c = 2; d = 3; } ];
