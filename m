From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Move test to strings
Date: Fri, 15 Mar 2024 19:26:53 +0000
Message-ID: <296237.patch.b7ea19e44338@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/b7ea19e443383c4075f65b8733a8b5d97bdd6d5f
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index c33932ccea15..488531890217 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -245,16 +245,6 @@ runTests {
     expected = (obj.extend (composeExtensions f (composeExtensions g h))).foo;
   };
 
-  testMakeIncludePathWithOneString = {
-    expr = (makeIncludePath [ "/usr" ]);
-    expected = "/usr/include";
-  };
-
-  testMakeIncludePathWithManyString = {
-    expr = (makeIncludePath [ "/usr" "/usr/local" ]);
-    expected = "/usr/include:/usr/local/include";
-  };
-
   testBitAnd = {
     expr = (bitAnd 3 10);
     expected = 2;
@@ -307,6 +297,16 @@ runTests {
     expected = "a\nb\nc\n";
   };
 
+  testMakeIncludePathWithOneString = {
+    expr = (makeIncludePath [ "/usr" ]);
+    expected = "/usr/include";
+  };
+
+  testMakeIncludePathWithManyString = {
+    expr = (makeIncludePath [ "/usr" "/usr/local" ]);
+    expected = "/usr/include:/usr/local/include";
+  };
+
   testReplicateString = {
     expr = strings.replicate 5 "hello";
     expected = "hellohellohellohellohello";
