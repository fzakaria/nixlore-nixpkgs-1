From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/attrsets: add tests + improve docs for `filterAttrsRecursive`
Date: Thu, 08 Aug 2024 23:41:04 +0000
Message-ID: <333323.patch.6547b715c450@nixpkgs.nixlore.dev>
In-Reply-To: <333323@nixpkgs.nixlore.dev>
References: <333323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333323/commits/6547b715c4505a7a972a6aa73874f7e6f25a259d
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarify that the attrset is recursed top-down (testing the branch
nodes first).

This is unlike `mapAttrsRecursive`, which only applies the mapping
function to leaf nodes.
---
 lib/attrsets.nix   | 11 +++++++++++
 lib/tests/misc.nix | 19 +++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8bb4ef972fd8..65eb882afe2f 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -651,6 +651,10 @@ rec {
     Filter an attribute set recursively by removing all attributes for
     which the given predicate return false.
 
+    Note: the attrset is filtered top-down, first testing the predicate on "branch" attrs
+    before recursing towards leaf values.
+    This is different to `mapAttrsRecursive` and `mapAttrsRecursiveCond`, which only apply the mapping function to leaf nodes.
+
 
     # Inputs
 
@@ -676,6 +680,13 @@ rec {
     filterAttrsRecursive (n: v: v != null) { foo = { bar = null; }; }
     => { foo = {}; }
     ```
+    :::{.example}
+    ## `lib.attrsets.filterAttrsRecursive` removing branch nodes
+
+    ```nix
+    filterAttrsRecursive (n: v: n != "foo") { foo = { bar = null; }; hello = { world = "Hello, world!"; }; }
+    => { hello = { world = "Hello, world!"; }; }
+    ```
 
     :::
   */
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d59f5586b82d..714b38bdca26 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -46,6 +46,7 @@ let
     escapeXML
     evalModules
     filter
+    filterAttrsRecursive
     fix
     fold
     foldAttrs
@@ -1116,6 +1117,24 @@ runTests {
     };
   };
 
+  testFilterAttrsRecursiveExample1 = {
+    expr = filterAttrsRecursive (n: v: v != null) {
+      foo.bar = null;
+    };
+    expected = {
+      foo = { };
+    };
+  };
+
+  testFilterAttrsRecursiveExample2 = {
+    expr = filterAttrsRecursive (n: v: n != "foo") {
+      foo.bar = null;
+      hello.world = "Hello, world!";
+    };
+    expected = {
+      hello.world = "Hello, world!";
+    };
+  };
 
   testMergeAttrsListExample1 = {
     expr = attrsets.mergeAttrsList [ { a = 0; b = 1; } { c = 2; d = 3; } ];
