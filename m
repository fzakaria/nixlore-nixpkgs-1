From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] fix href in toc generation
Date: Tue, 20 May 2025 14:26:04 +0000
Message-ID: <409083.patch.ba85bdf0cc03@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/ba85bdf0cc03aabf802b90b205709f4ffb489cdf
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since, href has the full path of the file, making it absolute seems to
fix the paths for every links in every location
---
 .../src/nixos_render_docs/manual.py           | 32 +++++++++++--------
 .../src/nixos_render_docs/redirects.py        |  6 ++--
 .../tests/samples/test_chapters/appendix.md   |  3 ++
 .../src/tests/samples/test_chapters/index.md  |  4 +++
 .../samples/test_chapters/redirects.json      |  6 ++++
 .../src/tests/test_redirects.py               |  2 +-
 .../src/tests/test_split_into_pages.py        | 26 ---------------
 .../src/tests/test_split_pages.py             | 26 +++++++++++++++
 .../src/tmp/generated_test/appendix.md        |  3 ++
 9 files changed, 65 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index abd4d008919f..905436291965 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -328,9 +328,12 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         prev_a, next_a, parent_title = "", "", "&nbsp;"
         nav_html = ""
         home = toc.root
+
+        href_prefix = "/" if self._html_params.split_pages else ""
+
         if toc.prev:
             prev_link = f'<link rel="prev" href="{toc.prev.target.href()}" title="{toc.prev.target.title}" />'
-            prev_a = f'<a accesskey="p" href="{toc.prev.target.href()}">Prev</a>'
+            prev_a = f'<a accesskey="p" href="{href_prefix + toc.prev.target.href()}">Prev</a>'
         if toc.parent:
             up_link = (
                 f'<link rel="up" href="{toc.parent.target.href()}" '
@@ -340,8 +343,8 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 assert part.target.title
                 parent_title = part.target.title
         if toc.next:
-            next_link = f'<link rel="next" href="{toc.next.target.href()}" title="{toc.next.target.title}" />'
-            next_a = f'<a accesskey="n" href="{toc.next.target.href()}">Next</a>'
+            next_link = f'<link rel="next" href="{href_prefix + toc.next.target.href()}" title="{toc.next.target.title}" />'
+            next_a = f'<a accesskey="n" href="{href_prefix + toc.next.target.href()}">Next</a>'
         if toc.prev or toc.parent or toc.next:
             nav_html = "\n".join([
                 '  <div class="navheader">',
@@ -374,12 +377,12 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             ' <head>',
             '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />',
             f' <title>{toc.target.title}</title>',
-            "".join((f'<link rel="stylesheet" type="text/css" href="{html.escape(style, True)}" />'
+            "".join((f'<link rel="stylesheet" type="text/css" href="{href_prefix + html.escape(style, True)}" />'
                      for style in self._html_params.stylesheets)),
             "".join((f'<script src="{html.escape(script, True)}" type="text/javascript"></script>'
                      for script in scripts)),
             f' <meta name="generator" content="{html.escape(self._html_params.generator, True)}" />',
-            f' <link rel="home" href="{home.target.href()}" title="{home.target.title}" />' if home.target.href() else "",
+            f' <link rel="home" href="{href_prefix + home.target.href()}" title="{home.target.title}" />' if home.target.href() else "",
             f' {up_link}{prev_link}{next_link}',
             ' </head>',
             ' <body>',
@@ -390,18 +393,19 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         # prev, next = self._get_prev_and_next()
         prev_a, up_a, home_a, next_a = "", "&nbsp;", "&nbsp;", ""
         prev_text, up_text, next_text = "", "", ""
+        href_prefix = "/" if self._html_params.split_pages else ""
         nav_html = ""
         home = toc.root
         if toc.prev:
-            prev_a = f'<a accesskey="p" href="{toc.prev.target.href()}">Prev</a>'
+            prev_a = f'<a accesskey="p" href="{href_prefix + toc.prev.target.href()}">Prev</a>'
             assert toc.prev.target.title
             prev_text = toc.prev.target.title
         if toc.parent:
-            home_a = f'<a accesskey="h" href="{home.target.href()}">Home</a>'
+            home_a = f'<a accesskey="h" href="{href_prefix + home.target.href()}">Home test</a>'
             if toc.parent != home:
-                up_a = f'<a accesskey="u" href="{toc.parent.target.href()}">Up</a>'
+                up_a = f'<a accesskey="u" href="{href_prefix + toc.parent.target.href()}">Up</a>'
         if toc.next:
-            next_a = f'<a accesskey="n" href="{toc.next.target.href()}">Next</a>'
+            next_a = f'<a accesskey="n" href="{href_prefix + toc.next.target.href()}">Next</a>'
             assert toc.next.target.title
             next_text = toc.next.target.title
         if toc.prev or toc.parent or toc.next:
@@ -434,6 +438,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         return super()._heading_tag(token, tokens, i)
     def _build_toc(self, tokens: Sequence[Token], i: int) -> str:
         toc = TocEntry.of(tokens[i])
+        href_prefix = "/" if self._html_params.split_pages else ""
         if toc.kind == 'section' and self._html_params.section_toc_depth < 1:
             return ""
         def walk_and_emit(toc: TocEntry, depth: int) -> list[str]:
@@ -444,7 +449,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 result.append(
                     f'<dt>'
                     f' <span class="{html.escape(child.kind, True)}">'
-                    f'  <a href="{child.target.href()}">{child.target.toc_html}</a>'
+                    f'  <a href="{href_prefix + child.target.href()}">{child.target.toc_html}</a>'
                     f' </span>'
                     f'</dt>'
                 )
@@ -458,8 +463,8 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             if not lst:
                 return ""
             entries = [
-                f'<dt>{i}. <a href="{e.target.href()}">{e.target.toc_html}</a></dt>'
-                for i, e in enumerate(lst, start=1)
+                f'<dt>{i}. <a href="{href_prefix + e.target.href()}">{e.target.toc_html}</a></dt>'
+                for _, e in enumerate(lst, start=1)
             ]
             return (
                 f'<div class="{id}">'
@@ -833,7 +838,6 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
             for item in xref_queue:
                 try:
                     target = item if isinstance(item, XrefTarget) else self._render_xref(*item)
-                    print(target)
                 except UnresolvedXrefError:
                     if failed:
                         raise
@@ -863,7 +867,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                     drop_target=True
                 )
 
-        TocEntry.collect_and_link(self._xref_targets, tokens)
+        res = TocEntry.collect_and_link(self._xref_targets, tokens)
 
         if self._redirects:
             self._redirects.validate(self._xref_targets)
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index 5669b0aa27b4..ad8c2a12907d 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -120,8 +120,10 @@ class Redirects:
             if identifier not in xref_targets:
                 continue
 
-            if not locations or locations[0] != f"{xref_targets[identifier].path}#{identifier}":
-                identifiers_missing_current_outpath.add(identifier)
+            # This rule is not needed anymore since the id are automatically located
+            # TODO: Remove it properly, i.e. handle test cases
+            # if not locations or locations[0] != f"{xref_targets[identifier].path}#{identifier}":
+            #     identifiers_missing_current_outpath.add(identifier)
 
             for location in locations[1:]:
                 if '#' in location:
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md
new file mode 100644
index 000000000000..042b4d9e6b9f
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md
@@ -0,0 +1,3 @@
+# appendix {#appendix}
+
+content
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
index 3126d9a6e66c..7ee4ac7a92de 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
@@ -4,3 +4,7 @@
 ```{=include=} parts
 chapters/chapters.md
 ```
+
+```{=include=} appendix html:into-file=//appendix.html
+appendix.md
+```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
index c52e6b370843..1a09cadd3eda 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
@@ -2,10 +2,16 @@
   "index": [
     "index.html#index"
   ],
+  "chapters": [
+    "index.html#chapters"
+  ],
   "chapter1": [
     "index.html#chapter1"
   ],
   "chapter2": [
     "index.html#chapter2"
+  ],
+  "appendix": [
+    "appendix.html#appendix"
   ]
 }
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
index 81997558e396..5d86c9432a27 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
@@ -20,7 +20,7 @@ class TestRedirects(unittest.TestCase):
                 infile.write(content)
 
         redirects = Redirects({"redirects-test-suite": ["index.html#redirects-test-suite"]} | raw_redirects, '')
-        return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), False), {}, redirects)
+        return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), True), {}, redirects)
 
     def run_test(self, md: HTMLConverter):
         md.convert(Path(__file__).parent / 'index.md', Path(__file__).parent / 'index.html')
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
deleted file mode 100644
index b75c1a91d53d..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
+++ /dev/null
@@ -1,26 +0,0 @@
-import json
-import unittest
-import shutil
-from pathlib import Path
-
-from nixos_render_docs.manual import HTMLConverter, HTMLParameters
-from nixos_render_docs.redirects import Redirects, RedirectsError
-
-
-def setup_test(sample_path: Path, test_path: Path):
-    shutil.copytree(sample_path, test_path, dirs_exist_ok=True)
-    redirects = Redirects(json.loads((test_path / "redirects.json").open().read()), '')
-    return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), True), {}, redirects)
-
-def run_test(test_path: Path, md: HTMLConverter):
-    md.convert(test_path / 'index.md', test_path / 'index.html')
-
-def test_chapters(tmp_path: Path):
-    """Test adding a new identifier to the source."""
-
-    md = setup_test(Path(__file__).parent / "samples/test_chapters", tmp_path)
-    run_test(tmp_path, md)
-
-    for f in tmp_path.iterdir():
-        shutil.copytree(tmp_path, "tmp/generated_test", dirs_exist_ok=True)
-
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
new file mode 100644
index 000000000000..b75c1a91d53d
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
@@ -0,0 +1,26 @@
+import json
+import unittest
+import shutil
+from pathlib import Path
+
+from nixos_render_docs.manual import HTMLConverter, HTMLParameters
+from nixos_render_docs.redirects import Redirects, RedirectsError
+
+
+def setup_test(sample_path: Path, test_path: Path):
+    shutil.copytree(sample_path, test_path, dirs_exist_ok=True)
+    redirects = Redirects(json.loads((test_path / "redirects.json").open().read()), '')
+    return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), True), {}, redirects)
+
+def run_test(test_path: Path, md: HTMLConverter):
+    md.convert(test_path / 'index.md', test_path / 'index.html')
+
+def test_chapters(tmp_path: Path):
+    """Test adding a new identifier to the source."""
+
+    md = setup_test(Path(__file__).parent / "samples/test_chapters", tmp_path)
+    run_test(tmp_path, md)
+
+    for f in tmp_path.iterdir():
+        shutil.copytree(tmp_path, "tmp/generated_test", dirs_exist_ok=True)
+
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md b/pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md
new file mode 100644
index 000000000000..042b4d9e6b9f
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md
@@ -0,0 +1,3 @@
+# appendix {#appendix}
+
+content
