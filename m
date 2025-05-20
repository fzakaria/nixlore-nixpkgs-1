From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] first try at relative path
Date: Tue, 20 May 2025 14:26:08 +0000
Message-ID: <409083.patch.ef26e2324036@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/ef26e232403614b1b4ad354695a62079e510fef5
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/manual.py           | 49 ++++++++++---------
 .../src/nixos_render_docs/manual_structure.py | 22 +++++++++
 .../chapters/chapter1.chapter.md              |  3 --
 .../chapters/chapter2.chapter.md              |  3 --
 .../test_chapters/chapters/chapters.md        |  6 ---
 .../src/tests/samples/test_chapters/index.md  |  3 +-
 .../test_chapters/part1/chapter1.chapter.md   |  3 ++
 .../test_chapters/part1/chapter2.chapter.md   |  3 ++
 .../samples/test_chapters/part1/chapters.md   |  6 +++
 .../test_chapters/part2/chapter1.chapter.md   |  3 ++
 .../test_chapters/part2/chapter2.chapter.md   |  3 ++
 .../samples/test_chapters/part2/chapters.md   |  6 +++
 .../samples/test_chapters/redirects.json      | 15 ++++--
 .../src/tests/test_split_pages.py             |  2 +-
 14 files changed, 88 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter2.chapter.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapters.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 408a697996ec..00ac2321b830 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -329,22 +329,20 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         nav_html = ""
         home = toc.root
 
-        href_prefix = "/" if self._html_params.split_pages else ""
-
         if toc.prev:
-            prev_link = f'<link rel="prev" href="{toc.prev.target.href()}" title="{toc.prev.target.title}" />'
-            prev_a = f'<a accesskey="p" href="{href_prefix + toc.prev.target.href()}">Prev</a>'
+            prev_link = f'<link rel="prev" href="{toc.prev.target.href_from(toc.target)}" title="{toc.prev.target.title}" />'
+            prev_a = f'<a accesskey="p" href="{toc.prev.target.href_from(toc.target)}">Prev</a>'
         if toc.parent:
             up_link = (
-                f'<link rel="up" href="{toc.parent.target.href()}" '
+                f'<link rel="up" href="{toc.parent.target.href_from(toc.target)}" '
                 f'title="{toc.parent.target.title}" />'
             )
             if (part := toc.parent) and part.kind != 'book':
                 assert part.target.title
                 parent_title = part.target.title
         if toc.next:
-            next_link = f'<link rel="next" href="{href_prefix + toc.next.target.href()}" title="{toc.next.target.title}" />'
-            next_a = f'<a accesskey="n" href="{href_prefix + toc.next.target.href()}">Next</a>'
+            next_link = f'<link rel="next" href="{toc.next.target.href_from(toc.target)}" title="{toc.next.target.title}" />'
+            next_a = f'<a accesskey="n" href="{toc.next.target.href_from(toc.target)}">Next</a>'
         if toc.prev or toc.parent or toc.next:
             nav_html = "\n".join([
                 '  <div class="navheader">',
@@ -384,12 +382,12 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             ' <head>',
             '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />',
             f' <title>{toc.target.title}</title>',
-            "".join((f'<link rel="stylesheet" type="text/css" href="{href_prefix + html.escape(style, True)}" />'
+            "".join((f'<link rel="stylesheet" type="text/css" href="{html.escape(style, True)}" />'
                      for style in self._html_params.stylesheets)),
             "".join((f'<script src="{html.escape(script, True)}" type="text/javascript"></script>'
                      for script in scripts)),
             f' <meta name="generator" content="{html.escape(self._html_params.generator, True)}" />',
-            f' <link rel="home" href="{href_prefix + home.target.href()}" title="{home.target.title}" />' if home.target.href() else "",
+            f' <link rel="home" href="{home.target.href_from(toc.target)}" title="{home.target.title}" />' if home.target.href() else "",
             f' {up_link}{prev_link}{next_link}',
             ' </head>',
             ' <body>',
@@ -400,19 +398,18 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         # prev, next = self._get_prev_and_next()
         prev_a, up_a, home_a, next_a = "", "&nbsp;", "&nbsp;", ""
         prev_text, up_text, next_text = "", "", ""
-        href_prefix = "/" if self._html_params.split_pages else ""
         nav_html = ""
         home = toc.root
         if toc.prev:
-            prev_a = f'<a accesskey="p" href="{href_prefix + toc.prev.target.href()}">Prev</a>'
+            prev_a = f'<a accesskey="p" href="{toc.prev.target.href_from(toc.target)}">Prev</a>'
             assert toc.prev.target.title
             prev_text = toc.prev.target.title
         if toc.parent:
-            home_a = f'<a accesskey="h" href="{href_prefix + home.target.href()}">Home test</a>'
+            home_a = f'<a accesskey="h" href="{home.target.href_from(toc.target)}">Home</a>'
             if toc.parent != home:
-                up_a = f'<a accesskey="u" href="{href_prefix + toc.parent.target.href()}">Up</a>'
+                up_a = f'<a accesskey="u" href="{toc.parent.target.href_from(toc.target)}">Up</a>'
         if toc.next:
-            next_a = f'<a accesskey="n" href="{href_prefix + toc.next.target.href()}">Next</a>'
+            next_a = f'<a accesskey="n" href="{toc.next.target.href_from(toc.target)}">Next</a>'
             assert toc.next.target.title
             next_text = toc.next.target.title
         if toc.prev or toc.parent or toc.next:
@@ -445,10 +442,9 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         return super()._heading_tag(token, tokens, i)
     def _build_toc(self, tokens: Sequence[Token], i: int) -> str:
         toc = TocEntry.of(tokens[i])
-        href_prefix = "/" if self._html_params.split_pages else ""
         if toc.kind == 'section' and self._html_params.section_toc_depth < 1:
             return ""
-        def walk_and_emit(toc: TocEntry, depth: int) -> list[str]:
+        def walk_and_emit(toc: TocEntry, root_toc:  TocEntry, depth: int) -> list[str]:
             if depth <= 0:
                 return []
             result = []
@@ -456,13 +452,13 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 result.append(
                     f'<dt>'
                     f' <span class="{html.escape(child.kind, True)}">'
-                    f'  <a href="{href_prefix + child.target.href()}">{child.target.toc_html}</a>'
+                    f'  <a href="{child.target.href_from(root_toc.target)}">{child.target.toc_html}</a>'
                     f' </span>'
                     f'</dt>'
                 )
                 # we want to look straight through parts because docbook-xsl did too, but it
                 # also makes for more uesful top-level tocs.
-                next_level = walk_and_emit(child, depth - (0 if child.kind == 'part' else 1))
+                next_level = walk_and_emit(child, root_toc, depth - (0 if child.kind == 'part' else 1))
                 if next_level:
                     result.append(f'<dd><dl>{"".join(next_level)}</dl></dd>')
             return result
@@ -470,7 +466,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             if not lst:
                 return ""
             entries = [
-                f'<dt>{i}. <a href="{href_prefix + e.target.href()}">{e.target.toc_html}</a></dt>'
+                f'<dt>{i}. <a href="{e.target.href_from(toc.target)}">{e.target.toc_html}</a></dt>'
                 for _, e in enumerate(lst, start=1)
             ]
             return (
@@ -493,7 +489,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             toc_depth = self._html_params.chunk_toc_depth
         else:
             toc_depth = self._html_params.toc_depth
-        if not (items := walk_and_emit(toc, toc_depth)):
+        if not (items := walk_and_emit(toc, toc, toc_depth)):
             return ""
         figures = build_list("Figures", "list-of-figures", toc.figures)
         examples = build_list("Examples", "list-of-examples", toc.examples)
@@ -547,6 +543,10 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 ]
                 self._in_dir = (in_dir / path).parent
 
+
+                print("laaaaaaaa: ", self._in_dir, in_dir, state[4], (in_dir / path))
+                print(f"current path: {self._in_dir}, file path: {path}")
+
                 if Path(path).is_relative_to(Path(in_dir)):
                     sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html").as_posix()
                 else:
@@ -556,12 +556,13 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
 
                 file_path = (self._base_path / sub_file).with_suffix(".html")
 
-                print(f"write file to: {file_path}")
+                print(f"2) write file to: {file_path}")
 
                 if not file_path.parent.exists():
                     file_path.parent.mkdir(exist_ok=True)
 
                 file_path.write_text("".join(inner))
+                self._in_dir = self._in_dir.parent
         else:
             inner = []
             if into:
@@ -582,6 +583,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 (self._base_path / into).write_text("".join(inner))
 
         self._pop(state)
+        print(f"and popped: {self._in_dir}")
         return "".join(outer)
 
     def _included_thing_split(self, tag: str, token: Token, tokens: Sequence[Token], i: int) -> str:
@@ -603,12 +605,15 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         toc = TocEntry.of(fragments[0][0][0])
 
         in_dir = self._in_dir
+
+
         for included, path in fragments:
             inner = [
                 self._file_header(toc),
                 self.render(included),
                 self._file_footer(toc)
             ]
+
             self._in_dir = (in_dir / path).parent
 
             if Path(path).is_relative_to(Path(in_dir)):
@@ -620,7 +625,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
 
             file_path = (self._base_path / sub_file).with_suffix(".html")
 
-            print(f"write file to: {file_path}")
+            print(f"1) write file to: {file_path}")
 
             if not file_path.parent.exists():
                 file_path.parent.mkdir(exist_ok=True)
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py
index 64effecb88f5..9a39df9fccaa 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py
@@ -1,6 +1,7 @@
 from __future__ import annotations
 
 import dataclasses as dc
+from pathlib import Path
 import html
 import itertools
 
@@ -133,6 +134,27 @@ class XrefTarget:
        mostly useful for docbook compatibility"""
     drop_target: bool = False
 
+    def href_from(self, origin: XrefTarget) -> str:
+        path_to = Path(origin.path)
+        path_from = Path(self.path)
+
+        # print("looking for path to reach {} from {}".format(path_from, path_to))
+
+        nb_back = 0
+        while not path_from.is_relative_to(path_to.parent):
+            # print("step: ", path_from, path_to)
+
+            path_to = path_to.parent
+            nb_back += 1
+
+        backtrack = "/".join([".." for _ in range(0, nb_back)])
+
+        path = backtrack / path_from.relative_to(path_to.parent)
+
+        # path = "" if self.drop_target else html.escape(self.path, True)
+
+        return path if self.drop_fragment else f"{path}#{html.escape(self.id, True)}"
+
     def href(self) -> str:
         path = "" if self.drop_target else html.escape(self.path, True)
         return path if self.drop_fragment else f"{path}#{html.escape(self.id, True)}"
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md
deleted file mode 100644
index cd384ca56fd2..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# chapter 1 {#chapter1}
-
-chapter1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md
deleted file mode 100644
index 543b31ace434..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# chapter 2 {#chapter2}
-
-chapter2
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
deleted file mode 100644
index 6d5dd07db25f..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
+++ /dev/null
@@ -1,6 +0,0 @@
-# Chapters {#chapters}
-
-```{=include=} chapters
-chapter1.chapter.md
-chapter2.chapter.md
-```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
index 7ee4ac7a92de..3a022bf35335 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
@@ -2,7 +2,8 @@
 ## h2
 
 ```{=include=} parts
-chapters/chapters.md
+part1/chapters.md
+part2/chapters.md
 ```
 
 ```{=include=} appendix html:into-file=//appendix.html
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md
new file mode 100644
index 000000000000..e56ec45e2c0a
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md
@@ -0,0 +1,3 @@
+# chapter 1 {#p1-chapter1}
+
+p1 chapter1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter2.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter2.chapter.md
new file mode 100644
index 000000000000..7956ef51b612
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter2.chapter.md
@@ -0,0 +1,3 @@
+# chapter 2 {#p1-chapter2}
+
+p1 chapter2
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapters.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapters.md
new file mode 100644
index 000000000000..61039d80ee94
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapters.md
@@ -0,0 +1,6 @@
+# Chapters {#p1-chapters}
+
+```{=include=} chapters
+chapter1.chapter.md
+chapter2.chapter.md
+```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md
new file mode 100644
index 000000000000..ad096b185811
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md
@@ -0,0 +1,3 @@
+# chapter 1 {#p2-chapter1}
+
+p2 chapter1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md
new file mode 100644
index 000000000000..2e9aa55050ad
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md
@@ -0,0 +1,3 @@
+# chapter 2 {#p2-chapter2}
+
+p2 chapter2
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md
new file mode 100644
index 000000000000..dfe2019448e6
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md
@@ -0,0 +1,6 @@
+# Chapters {#p2-chapters}
+
+```{=include=} chapters
+chapter1.chapter.md
+chapter2.chapter.md
+```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
index 1a09cadd3eda..bdb5488a9b8e 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
@@ -2,13 +2,22 @@
   "index": [
     "index.html#index"
   ],
-  "chapters": [
+  "p2-chapters": [
     "index.html#chapters"
   ],
-  "chapter1": [
+  "p2-chapter1": [
     "index.html#chapter1"
   ],
-  "chapter2": [
+  "p2-chapter2": [
+    "index.html#chapter2"
+  ],
+  "p1-chapters": [
+    "index.html#chapters"
+  ],
+  "p1-chapter1": [
+    "index.html#chapter1"
+  ],
+  "p1-chapter2": [
     "index.html#chapter2"
   ],
   "appendix": [
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
index a59de3596852..4665045e6fa5 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
@@ -22,5 +22,5 @@ def test_chapters(tmp_path: Path):
     run_test(tmp_path, md)
 
     for f in tmp_path.iterdir():
-        shutil.copytree(tmp_path, "src/tmp/generated_test", dirs_exist_ok=True)
+        shutil.copytree(tmp_path, "/tmp/generated_test", dirs_exist_ok=True)
 
