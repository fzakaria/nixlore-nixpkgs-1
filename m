From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests: add tests for `lib.attrsets.collect`
Date: Mon, 16 Sep 2024 15:21:46 +0000
Message-ID: <342330.patch.86dfcc231cc2@nixpkgs.nixlore.dev>
In-Reply-To: <342330@nixpkgs.nixlore.dev>
References: <342330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342330/commits/86dfcc231cc2c893f982f6733fedabea9cca07f5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f5f1fb5e7c2d..9c85991829c7 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -35,6 +35,7 @@ let
     callPackageWith
     cartesianProduct
     cli
+    collect
     composeExtensions
     composeManyExtensions
     concatLines
@@ -297,6 +298,31 @@ runTests {
     ];
   };
 
+  testCollect = {
+    expr = [
+      (collect (x: x ? special) {
+        a.b.c.special = true;
+        x.y.z.special = false;
+      })
+      (collect (x: x == 1) {
+        a = 1;
+        b = 2;
+        c = 3;
+        d.inner = 1;
+      })
+    ];
+    expected = [
+      [
+        { special = true; }
+        { special = false; }
+      ]
+      [
+        1
+        1
+      ]
+    ];
+  };
+
   testComposeExtensions = {
     expr =
       let
