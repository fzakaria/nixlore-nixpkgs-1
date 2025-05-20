From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] Start fixing/updating tests
Date: Tue, 20 May 2025 14:26:24 +0000
Message-ID: <409083.patch.98456e665c80@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/98456e665c8007594448af59c69cbe9c508a2390
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/manual.py           |   2 +-
 .../src/nixos_render_docs/redirects.py        |   9 +-
 .../src/tests/test_redirects.py               | 110 +++++++++++-------
 3 files changed, 76 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 77b636351e94..f09b693dd170 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -373,7 +373,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 redirects_path.parent.mkdir(parents=True, exist_ok=True)
 
             with open(redirects_path.as_posix(), 'w') as file:
-                file.write(self._redirects.get_redirect_script(toc.target.path, str(self._outfile)))
+                file.write(self._redirects.get_redirect_script(str(self._outfile)))
 
             scripts.append(redirects_file_name)
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index acc003577844..3066e4e32d9c 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -162,10 +162,10 @@ class Redirects:
 
         self._xref_targets = xref_targets
 
-    def get_client_redirects(self, target: str, current_location: str):
-        paths_to_target = {src for src, dest in self.get_server_redirects().items() if dest == target}
+    def get_client_redirects(self, current_location: str):
         client_redirects = {}
         for locations in self._raw_redirects.values():
+            _, id_to_redirect_to = locations[0].split("#")
             for location in locations[1:]:
                 if '#' not in location:
                     continue
@@ -173,7 +173,6 @@ class Redirects:
                 # FIXME: Quick fix so that each file get the information to redirect to anywhere
                 # if path not in [target, *paths_to_target]:
                 #    continue
-                _, id_to_redirect_to = locations[0].split("#")
                 client_redirects[anchor] = self._xref_targets[id_to_redirect_to].href_from(current_location)
         return client_redirects
 
@@ -185,8 +184,8 @@ class Redirects:
                     server_redirects[location] = self._xref_targets[identifier].path
         return server_redirects
 
-    def get_redirect_script(self, target: str, current_location: str) -> str:
-        client_redirects = self.get_client_redirects(target, current_location)
+    def get_redirect_script(self, current_location: str) -> str:
+        client_redirects = self.get_client_redirects(current_location)
 
         id_to_location = { id:xref.path for (id, xref) in self._xref_targets.items() } | client_redirects
         script = self._redirects_script.replace("LOCATION_PLACEHOLDER", current_location)
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
index 8234e61c0364..72f8f0bee73b 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
@@ -1,14 +1,20 @@
 import json
 import unittest
+import shutil
 from pathlib import Path
+import pytest
 
 from nixos_render_docs.manual import HTMLConverter, HTMLParameters
 from nixos_render_docs.redirects import Redirects, RedirectsError
 
-
 class TestRedirects(unittest.TestCase):
-    def setup_test(self, sources, raw_redirects):
-        with open(Path(__file__).parent / 'index.md', 'w') as infile:
+    @pytest.fixture(autouse=True)
+    def inittmp(self, tmp_path):
+        self.tmp_path = tmp_path
+
+    def setup_test(self, sources, raw_redirects, tmp_path: Path):
+
+        with open(tmp_path / 'index.md', 'w') as infile:
             indexHTML = ["# Redirects test suite {#redirects-test-suite}\n## Setup steps"]
             for path in sources.keys():
                 outpath = f"{path.split('.md')[0]}.html"
@@ -16,18 +22,18 @@ class TestRedirects(unittest.TestCase):
             infile.write("\n".join(indexHTML))
 
         for filename, content in sources.items():
-            with open(Path(__file__).parent / filename, 'w') as infile:
+            with open(tmp_path / filename, 'w') as infile:
                 infile.write(content)
 
         redirects = Redirects({"redirects-test-suite": ["index.html#redirects-test-suite"]} | raw_redirects, '')
-        return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), True), {}, redirects)
+        return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, tmp_path, True), {}, redirects)
 
-    def run_test(self, md: HTMLConverter):
-        md.convert(Path(__file__).parent / 'index.md', Path(__file__).parent / 'index.html')
+    def run_test(self, md: HTMLConverter, tmp_path: Path):
+        md.convert(tmp_path / 'index.md', tmp_path / 'index.html')
 
-    def assert_redirect_error(self, expected_errors: dict, md: HTMLConverter):
+    def assert_redirect_error(self, expected_errors: dict, md: HTMLConverter, tmp_path: Path):
         with self.assertRaises(RuntimeError) as context:
-            self.run_test(md)
+            self.run_test(md, tmp_path)
 
         exception = context.exception.__cause__
         self.assertIsInstance(exception, RedirectsError)
@@ -42,66 +48,76 @@ class TestRedirects(unittest.TestCase):
         before = self.setup_test(
             sources={"foo.md": "# Foo {#foo}"},
             raw_redirects={"foo": ["foo.html#foo"]},
+            tmp_path=self.tmp_path
         )
-        self.run_test(before)
+        self.run_test(before, self.tmp_path)
 
         intermediate = self.setup_test(
             sources={"foo.md": "# Foo {#foo}\n## Bar {#bar}"},
             raw_redirects={"foo": ["foo.html#foo"]},
+            tmp_path=self.tmp_path
         )
-        self.assert_redirect_error({"identifiers_without_redirects": ["bar"]}, intermediate)
+        self.assert_redirect_error({"identifiers_without_redirects": ["bar"]}, intermediate, self.tmp_path)
 
         after = self.setup_test(
             sources={"foo.md": "# Foo {#foo}\n## Bar {#bar}"},
             raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"]},
+            tmp_path=self.tmp_path
         )
-        self.run_test(after)
+        self.run_test(after, self.tmp_path)
 
     def test_identifier_removed(self):
         """Test removing an identifier from the source."""
         before = self.setup_test(
             sources={"foo.md": "# Foo {#foo}\n## Bar {#bar}"},
             raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"]},
+            tmp_path=self.tmp_path
         )
-        self.run_test(before)
+        self.run_test(before, self.tmp_path)
 
         intermediate = self.setup_test(
             sources={"foo.md": "# Foo {#foo}"},
             raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"]},
+            tmp_path=self.tmp_path
         )
-        self.assert_redirect_error({"orphan_identifiers": ["bar"]}, intermediate)
+        self.assert_redirect_error({"orphan_identifiers": ["bar"]}, intermediate, self.tmp_path)
 
         after = self.setup_test(
             sources={"foo.md": "# Foo {#foo}"},
             raw_redirects={"foo": ["foo.html#foo"]},
+            tmp_path=self.tmp_path
         )
-        self.run_test(after)
+        self.run_test(after, self.tmp_path)
 
     def test_identifier_renamed(self):
         """Test renaming an identifier in the source."""
         before = self.setup_test(
             sources={"foo.md": "# Foo {#foo}\n## Bar {#bar}"},
             raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"]},
+            tmp_path=self.tmp_path
         )
-        self.run_test(before)
+        self.run_test(before, self.tmp_path)
 
         intermediate = self.setup_test(
             sources={"foo.md": "# Foo Prime {#foo-prime}\n## Bar {#bar}"},
             raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar"]},
+            tmp_path = self.tmp_path
         )
         self.assert_redirect_error(
             {
                 "identifiers_without_redirects": ["foo-prime"],
                 "orphan_identifiers": ["foo"]
             },
-            intermediate
+            intermediate,
+            self.tmp_path
         )
 
         after = self.setup_test(
             sources={"foo.md": "# Foo Prime {#foo-prime}\n## Bar {#bar}"},
             raw_redirects={"foo-prime": ["foo.html#foo-prime", "foo.html#foo"], "bar": ["foo.html#bar"]},
+            tmp_path=self.tmp_path
         )
-        self.run_test(after)
+        self.run_test(after, self.tmp_path)
 
     def test_conflicting_anchors(self):
         """Test for conflicting anchors."""
@@ -110,9 +126,10 @@ class TestRedirects(unittest.TestCase):
             raw_redirects={
                 "foo": ["foo.html#foo", "foo.html#bar"],
                 "bar": ["foo.html#bar"],
-            }
+            },
+            tmp_path = self.tmp_path
         )
-        self.assert_redirect_error({"conflicting_anchors": ["bar"]}, md)
+        self.assert_redirect_error({"conflicting_anchors": ["bar"]}, md, self.tmp_path)
 
     def test_divergent_redirect(self):
         """Test for divergent redirects."""
@@ -124,18 +141,20 @@ class TestRedirects(unittest.TestCase):
             raw_redirects={
                 "foo": ["foo.html#foo", "old-foo.html"],
                 "bar": ["bar.html#bar", "old-foo.html"]
-            }
+            },
+            tmp_path = self.tmp_path
         )
-        self.assert_redirect_error({"divergent_redirects": ["old-foo.html"]}, md)
+        self.assert_redirect_error({"divergent_redirects": ["old-foo.html"]}, md, self.tmp_path)
 
     def test_no_client_redirects(self):
         """Test fetching client side redirects and ignore server-side ones."""
         md = self.setup_test(
             sources={"foo.md": "# Foo {#foo}\n## Bar {#bar}"},
-            raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar", "bar.html"]}
+            raw_redirects={"foo": ["foo.html#foo"], "bar": ["foo.html#bar", "bar.html"]},
+            tmp_path = self.tmp_path
         )
-        self.run_test(md)
-        self.assertEqual(md._redirects.get_client_redirects("foo.html"), {})
+        self.run_test(md, self.tmp_path)
+        self.assertEqual(md._redirects.get_client_redirects("foo.html"), {}, self.tmp_path)
 
     def test_basic_redirect_matching(self):
         """Test client-side redirects getter with a simple redirect mapping"""
@@ -145,12 +164,16 @@ class TestRedirects(unittest.TestCase):
                 'foo': ['foo.html#foo', 'foo.html#some-section', 'foo.html#another-section'],
                 'bar': ['foo.html#bar'],
             },
+            tmp_path=self.tmp_path
         )
-        self.run_test(md)
+        self.run_test(md, self.tmp_path)
 
         client_redirects = md._redirects.get_client_redirects("foo.html")
-        expected_redirects = {'some-section': 'foo.html#foo', 'another-section': 'foo.html#foo'}
-        self.assertEqual(client_redirects, expected_redirects)
+        expected_redirects = {
+            'some-section': 'foo.html',
+            'another-section': 'foo.html'
+        }
+        self.assertEqual(client_redirects, expected_redirects, self.tmp_path)
 
     def test_advanced_redirect_matching(self):
         """Test client-side redirects getter with a complex redirect mapping"""
@@ -160,17 +183,24 @@ class TestRedirects(unittest.TestCase):
                 'foo': ['foo.html#foo', 'foo.html#some-section', 'bar.html#foo'],
                 'bar': ['bar.html#bar', 'bar.html#another-section'],
             },
+            tmp_path=self.tmp_path
         )
-        self.run_test(md)
-        self.assertEqual(md._redirects.get_client_redirects("index.html"), {})
 
-        client_redirects = md._redirects.get_client_redirects("foo.html")
-        expected_redirects = {'some-section': 'foo.html#foo'}
-        self.assertEqual(client_redirects, expected_redirects)
+        expected_redirects = {
+            'some-section': 'foo.html',
+            'foo': 'foo.html',
+            'another-section': 'bar.html'
+        }
+        self.run_test(md, self.tmp_path)
+        self.assertEqual(md._redirects.get_client_redirects("index.html"), expected_redirects)
 
-        client_redirects = md._redirects.get_client_redirects("bar.html")
-        expected_redirects = {'foo': 'foo.html#foo', 'another-section': 'bar.html#bar'}
-        self.assertEqual(client_redirects, expected_redirects)
+        expected_nested_redirects = {
+            'some-section': '../foo.html',
+            'foo': '../foo.html',
+            'another-section': '../bar.html'
+        }
+        client_redirects = md._redirects.get_client_redirects("baz-chapter/baz.html")
+        self.assertEqual(client_redirects, expected_nested_redirects)
 
     def test_server_redirects(self):
         """Test server-side redirects getter"""
@@ -180,8 +210,9 @@ class TestRedirects(unittest.TestCase):
                 'foo': ['foo.html#foo', 'foo-prime.html'],
                 'bar': ['bar.html#bar', 'bar-prime.html'],
             },
+            tmp_path=self.tmp_path
         )
-        self.run_test(md)
+        self.run_test(md, self.tmp_path)
 
         server_redirects = md._redirects.get_server_redirects()
         expected_redirects = {'foo-prime.html': 'foo.html', 'bar-prime.html': 'bar.html'}
@@ -195,9 +226,10 @@ class TestRedirects(unittest.TestCase):
                 'foo': ['foo.html#foo', 'foo-prime.html'],
                 'bar': ['bar.html#bar', 'foo-prime.html#old'],
             },
+            tmp_path=self.tmp_path
         )
-        self.run_test(md)
+        self.run_test(md, self.tmp_path)
 
         client_redirects = md._redirects.get_client_redirects("foo.html")
-        expected_redirects = {'old': 'bar.html#bar'}
+        expected_redirects = {'old': 'bar.html'}
         self.assertEqual(client_redirects, expected_redirects)
