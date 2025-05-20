From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] Revert "remove tests that check or related to check the location since this will"
Date: Tue, 20 May 2025 14:26:26 +0000
Message-ID: <409083.patch.597715ba3342@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/597715ba33428a6ddfbcf73bbbf10f6df4dee81d
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 69e5ff61575b82b501d09f1ee0c55961972a961b.
---
 .../src/tests/test_redirects.py               | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
index 72f8f0bee73b..cdd466bb23a1 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
@@ -119,6 +119,62 @@ class TestRedirects(unittest.TestCase):
         )
         self.run_test(after, self.tmp_path)
 
+    def test_leaf_identifier_moved_to_different_file(self):
+        """Test moving a leaf identifier to a different output path."""
+        before = self.setup_test(
+            sources={"foo.md": "# Foo {#foo}\n## Bar {#bar}"},
+            raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"]},
+        )
+        self.run_test(before)
+
+        intermediate = self.setup_test(
+            sources={
+                "foo.md": "# Foo {#foo}",
+                "bar.md": "# Bar {#bar}"
+            },
+            raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#foo"]},
+        )
+        self.assert_redirect_error({"identifiers_missing_current_outpath": ["bar"]}, intermediate)
+
+        after = self.setup_test(
+            sources={
+                "foo.md": "# Foo {#foo}",
+                "bar.md": "# Bar {#bar}"
+            },
+            raw_redirects={"foo": ["foo.html#foo"], "bar": ["bar.html#bar", "foo.html#bar"]},
+        )
+        self.run_test(after)
+
+    def test_non_leaf_identifier_moved_to_different_file(self):
+        """Test moving a non-leaf identifier to a different output path."""
+        before = self.setup_test(
+            sources={"foo.md": "# Foo {#foo}\n## Bar {#bar}\n### Baz {#baz}"},
+            raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"], "baz": ["foo.html#baz"]},
+        )
+        self.run_test(before)
+
+        intermediate = self.setup_test(
+            sources={
+                "foo.md": "# Foo {#foo}",
+                "bar.md": "# Bar {#bar}\n## Baz {#baz}"
+            },
+            raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"], "baz": ["foo.html#baz"]},
+        )
+        self.assert_redirect_error({"identifiers_missing_current_outpath": ["bar", "baz"]}, intermediate)
+
+        after = self.setup_test(
+            sources={
+                "foo.md": "# Foo {#foo}",
+                "bar.md": "# Bar {#bar}\n## Baz {#baz}"
+            },
+            raw_redirects={
+                "foo": ["foo.html#foo"],
+                "bar": ["bar.html#bar", "foo.html#bar"],
+                "baz": ["bar.html#baz", "foo.html#baz"]
+            },
+        )
+        self.run_test(after)
+
     def test_conflicting_anchors(self):
         """Test for conflicting anchors."""
         md = self.setup_test(
