From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/tests/misc.nix: move testFix into new category FIXED-POINTS
Date: Wed, 21 Aug 2024 22:08:30 +0000
Message-ID: <336414.patch.6749b1c4bcfe@nixpkgs.nixlore.dev>
In-Reply-To: <336414@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414/commits/6749b1c4bcfe88bdcfdea480ecda17a61e70ecbc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 7445c634558c..06df9fb02ec7 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -233,11 +233,6 @@ runTests {
     ];
   };
 
-  testFix = {
-    expr = fix (x: {a = if x ? a then "a" else "b";});
-    expected = {a = "a";};
-  };
-
   testComposeExtensions = {
     expr = let obj = makeExtensible (self: { foo = self.bar; });
                f = self: super: { bar = false; baz = true; };
@@ -1237,6 +1232,13 @@ runTests {
     attrsToList { someFunc= a: a + 1;}
   );
 
+# FIXED-POINTS
+
+  testFix = {
+    expr = fix (x: {a = if x ? a then "a" else "b";});
+    expected = {a = "a";};
+  };
+
 # GENERATORS
 # these tests assume attributes are converted to lists
 # in alphabetical order
