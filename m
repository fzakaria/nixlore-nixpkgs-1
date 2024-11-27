From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] move tests to attrsets
Date: Wed, 27 Nov 2024 20:55:34 +0000
Message-ID: <359668.patch.00b36fad08a0@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/00b36fad08a0210b047c924facd4f6e7f1c0956a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/attrsets.nix     | 107 +++++++++++++++++++++++++++++++++++++
 lib/tests/rename-spect.nix | 104 -----------------------------------
 2 files changed, 107 insertions(+), 104 deletions(-)
 create mode 100644 lib/tests/attrsets.nix
 delete mode 100644 lib/tests/rename-spect.nix

diff --git a/lib/tests/attrsets.nix b/lib/tests/attrsets.nix
new file mode 100644
index 000000000000..10695a8c6d26
--- /dev/null
+++ b/lib/tests/attrsets.nix
@@ -0,0 +1,107 @@
+let
+  lib = import ../default.nix;
+in
+
+lib.runTests {
+  # FIXME there weren't any lib.attrsets tests until I(@Atemu) added
+  # pathOperationsToAttrPaths; the other functions need to be tested too.
+
+  testPathOperationsToAttrPaths'Immediate = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" "from";
+    expected = [
+      {
+        name = "from";
+        value = [ "foo" ];
+      }
+    ];
+  };
+  testPathOperationsToAttrPaths'Nested1 = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "bar"
+        ];
+      }
+    ];
+  };
+  testPathOperationsToAttrPaths'Nested2 = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "bar"
+          "baz"
+        ];
+      }
+    ];
+  };
+  testPathOperationsToAttrPaths'NestedInSame = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
+      bar = "from";
+      baz = "to";
+    };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "bar"
+        ];
+      }
+      {
+        name = "to";
+        value = [
+          "foo"
+          "baz"
+        ];
+      }
+    ];
+  };
+  testPathOperationsToAttrPaths'CommonPrefix = {
+    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
+      common.prefix.bar = "from";
+      common.prefix.baz = "to";
+    };
+    expected = [
+      {
+        name = "from";
+        value = [
+          "foo"
+          "common"
+          "prefix"
+          "bar"
+        ];
+      }
+      {
+        name = "to";
+        value = [
+          "foo"
+          "common"
+          "prefix"
+          "baz"
+        ];
+      }
+    ];
+  };
+  testPathOperationsToAttrPaths = {
+    expr = lib.attrsets.pathOperationsToAttrPaths {
+      foo.bar = "from";
+      baz.quux = "to";
+    };
+    expected = {
+      from = [
+        "foo"
+        "bar"
+      ];
+      to = [
+        "baz"
+        "quux"
+      ];
+    };
+  };
+}
diff --git a/lib/tests/rename-spect.nix b/lib/tests/rename-spect.nix
deleted file mode 100644
index e116a03fa2f3..000000000000
--- a/lib/tests/rename-spect.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-let
-  lib = import ../default.nix;
-in
-
-lib.runTests {
-  testPathOperationsToAttrPaths'Immediate = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" "from";
-    expected = [
-      {
-        name = "from";
-        value = [ "foo" ];
-      }
-    ];
-  };
-  testPathOperationsToAttrPaths'Nested1 = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar = "from"; };
-    expected = [
-      {
-        name = "from";
-        value = [
-          "foo"
-          "bar"
-        ];
-      }
-    ];
-  };
-  testPathOperationsToAttrPaths'Nested2 = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" { bar.baz = "from"; };
-    expected = [
-      {
-        name = "from";
-        value = [
-          "foo"
-          "bar"
-          "baz"
-        ];
-      }
-    ];
-  };
-  testPathOperationsToAttrPaths'NestedInSame = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
-      bar = "from";
-      baz = "to";
-    };
-    expected = [
-      {
-        name = "from";
-        value = [
-          "foo"
-          "bar"
-        ];
-      }
-      {
-        name = "to";
-        value = [
-          "foo"
-          "baz"
-        ];
-      }
-    ];
-  };
-  testPathOperationsToAttrPaths'CommonPrefix = {
-    expr = lib.attrsets.pathOperationsToAttrPaths' [ ] "foo" {
-      common.prefix.bar = "from";
-      common.prefix.baz = "to";
-    };
-    expected = [
-      {
-        name = "from";
-        value = [
-          "foo"
-          "common"
-          "prefix"
-          "bar"
-        ];
-      }
-      {
-        name = "to";
-        value = [
-          "foo"
-          "common"
-          "prefix"
-          "baz"
-        ];
-      }
-    ];
-  };
-  testPathOperationsToAttrPaths = {
-    expr = lib.attrsets.pathOperationsToAttrPaths {
-      foo.bar = "from";
-      baz.quux = "to";
-    };
-    expected = {
-      from = [
-        "foo"
-        "bar"
-      ];
-      to = [
-        "baz"
-        "quux"
-      ];
-    };
-  };
-}
