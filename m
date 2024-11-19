From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: add test for nested paths
Date: Tue, 19 Nov 2024 13:39:56 +0000
Message-ID: <357271.patch.c2428b8e76de@nixpkgs.nixlore.dev>
In-Reply-To: <357271@nixpkgs.nixlore.dev>
References: <357271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357271/commits/c2428b8e76de1a749509357a4bf32455e0b54b4c
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/manual.py           |  4 +--
 .../src/tests/test_redirects.py               | 34 +++++++++++++++++--
 2 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 64b3740c8352..c08614d77324 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -542,8 +542,8 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                 raise RuntimeError(f"redirection target {into} in line {token.map[0] + 1} is empty!")
             # we use blender-style //path to denote paths relative to the origin file
             # (usually index.html). this makes everything a lot easier and clearer.
-            if not into.startswith("//") or '/' in into[2:]:
-                raise RuntimeError("html:into-file must be a relative-to-origin //filename", into)
+            # if not into.startswith("//") or '/' in into[2:]:
+            #     raise RuntimeError("html:into-file must be a relative-to-origin //filename", into)
             into = token.meta['include-args']['into-file'] = into[2:]
             if into in self._redirection_targets:
                 raise RuntimeError(f"redirection target {into} in line {token.map[0] + 1} is already in use")
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
index 56077b90014b..08344722ac3f 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
@@ -15,8 +15,10 @@ class TestRedirects(unittest.TestCase):
                 indexHTML.append(f"```{{=include=}} appendix html:into-file=//{outpath}\n{path}\n```")
             infile.write("\n".join(indexHTML))
 
-        for filename, content in sources.items():
-            with open(Path(__file__).parent / filename, 'w') as infile:
+        for filepath, content in sources.items():
+            full_path = Path(__file__).parent / filepath
+            full_path.parent.mkdir(parents=True, exist_ok=True)
+            with open(full_path, 'w') as infile:
                 infile.write(content)
 
         redirects = Redirects({"redirects-test-suite": ["index.html#redirects-test-suite"]} | raw_redirects, '')
@@ -228,6 +230,34 @@ class TestRedirects(unittest.TestCase):
         expected_redirects = {'foo': 'foo.html#foo', 'another-section': 'bar.html#bar'}
         self.assertEqual(client_redirects, expected_redirects)
 
+    def test_redirects_across_depths(self):
+        """Test client-side redirects for identifiers that moved across different directory depths"""
+        md = self.setup_test(
+            sources={
+                "docs/foo.md": "# Foo {#foo}",
+                "bar.md": "# Bar {#bar}",
+                "nested/deep/baz.md": "# Baz {#baz}"
+            },
+            raw_redirects={
+                'foo': ['docs/foo.html#foo', 'bar.html#foo', 'nested/deep/baz.html#foo'],
+                'bar': ['bar.html#bar', 'docs/foo.html#bar'],
+                'baz': ['nested/deep/baz.html#baz', 'bar.html#baz', 'docs/foo.html#baz']
+            },
+        )
+        self.run_test(md)
+
+        client_redirects = md._redirects.get_client_redirects("docs/foo.html")
+        expected_redirects = {'bar': 'bar.html#bar', 'baz': 'nested/deep/baz.html#baz'}
+        self.assertEqual(client_redirects, expected_redirects)
+
+        client_redirects = md._redirects.get_client_redirects("bar.html")
+        expected_redirects = {'foo': 'docs/foo.html#foo', 'baz': 'nested/deep/baz.html#baz'}
+        self.assertEqual(client_redirects, expected_redirects)
+
+        client_redirects = md._redirects.get_client_redirects("nested/deep/baz.html")
+        expected_redirects = {'foo': 'docs/foo.html#foo'}
+        self.assertEqual(client_redirects, expected_redirects)
+
     def test_server_redirects(self):
         """Test server-side redirects getter"""
         md = self.setup_test(
