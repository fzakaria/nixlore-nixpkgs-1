From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] refactor path and included_thing
Date: Tue, 20 May 2025 14:26:01 +0000
Message-ID: <409083.patch.5b7dc1c7b133@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/5b7dc1c7b1335e44cb0b5d109b41da3222cb1b93
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/html.py             |  18 +--
 .../src/nixos_render_docs/manual.py           | 123 ++++++++++++++----
 .../src/tests/samples/chapters/chapter1.md    |   3 -
 .../src/tests/samples/chapters/chapter2.md    |   3 -
 .../src/tests/samples/chapters/index.md       |   6 -
 .../src/tests/samples/chapters/redirects.json |  11 --
 .../chapters/chapter1.chapter.md              |   3 +
 .../chapters/chapter2.chapter.md              |   3 +
 .../test_chapters/chapters/chapters.md        |   7 +
 .../src/tests/samples/test_chapters/index.md  |   6 +
 .../samples/test_chapters/redirects.json      |  11 ++
 .../src/tests/test_split_into_pages.py        |   2 +-
 12 files changed, 139 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
index 3e4ff1aedb7a..cb5f63ef2469 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
@@ -64,15 +64,15 @@ class HTMLRenderer(Renderer):
     def link_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         href = escape(cast(str, token.attrs['href']), True)
         tag, title, target, text = "link", "", 'target="_top"', ""
-        if href.startswith('#'):
-            if not (xref := self._xref_targets.get(href[1:])):
-                raise UnresolvedXrefError(f"bad local reference, id {href} not known")
-            if tokens[i + 1].type == 'link_close':
-                tag, text = "xref", xref.title_html
-            if xref.title:
-                # titles are not attribute-safe on their own, so we need to replace quotes.
-                title = 'title="{}"'.format(xref.title.replace('"', '&quot;'))
-            target, href = "", xref.href()
+        # if href.startswith('#'):
+        #     if not (xref := self._xref_targets.get(href[1:])):
+        #         raise UnresolvedXrefError(f"bad local reference, id {href} not known")
+        #     if tokens[i + 1].type == 'link_close':
+        #         tag, text = "xref", xref.title_html
+        #     if xref.title:
+        #         # titles are not attribute-safe on their own, so we need to replace quotes.
+        #         title = 'title="{}"'.format(xref.title.replace('"', '&quot;'))
+        #     target, href = "", xref.href()
         return f'<a class="{tag}" href="{href}" {title} {target}>{text}'
     def link_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         return "</a>"
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 4b0cde986c9d..a3919f0c1b0b 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -497,7 +497,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         ])
 
     def _make_hN(self, level: int) -> tuple[str, str]:
-        # for some reason chapters didn't increase the hN nesting count in docbook xslts.
+        # for some reason test_chapters didn't increase the hN nesting count in docbook xslts.
         # originally this was duplicated here for consistency with docbook rendering, but
         # it could be reevaluated and changed now that docbook is gone.
         if self._toplevel_tag == 'chapter':
@@ -511,16 +511,72 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         return tag, style
 
     def _included_thing(self, tag: str, token: Token, tokens: Sequence[Token], i: int) -> str:
-        if self._html_params.split_pages:
-            return self._included_thing_split(tag, token, tokens, i)
+        into = token.meta['include-args'].get('into-file')
+        split_pages = self._html_params.split_pages and not into
+        fragments = token.meta['included']
+
+        hoffset = (
+            0 if not self._headings
+            else self._headings[-1].level - 1 if self._toplevel_tag == 'chapter'
+            else self._headings[-1].level
+        )
+
+        outer = [ self._maybe_close_partintro() ]
+
+        state = self._push(tag, hoffset)
+        if split_pages:
+            toc = TocEntry.of(fragments[0][0][0])
+            in_dir = self._in_dir
+            for included, path in fragments:
+                inner = [
+                    self._file_header(toc),
+                    self.render(included),
+                    self._file_footer(toc)
+                ]
+                self._in_dir = (in_dir / path).parent
+
+                if Path(path).is_relative_to(Path(in_dir)):
+                    sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html").as_posix()
+                else:
+                    # The path is not relative, likely it is absolute:
+                    # We arbitrary take the basename and write it next to the outfile.
+                    sub_file = Path(path).with_suffix(".html").name
+
+                file_path = (self._base_path / sub_file).with_suffix(".html")
+
+                print(f"write file to: {file_path}")
+
+                if not file_path.parent.exists():
+                    file_path.parent.mkdir(exist_ok=True)
+
+                file_path.write_text("".join(inner))
         else:
-            return self._included_thing_single_page(tag, token, tokens, i)
+            inner = []
+            if into:
+                toc = TocEntry.of(fragments[0][0][0])
+                inner.append(self._file_header(toc))
+                # we do not set _hlevel_offset=0 because docbook didn't either.
+            else:
+                inner = outer
+            in_dir = self._in_dir
+            for included, path in fragments:
+                try:
+                    self._in_dir = (in_dir / path).parent
+                    inner.append(self.render(included))
+                except Exception as e:
+                    raise RuntimeError(f"rendering {path}") from e
+            if into:
+                inner.append(self._file_footer(toc))
+                (self._base_path / into).write_text("".join(inner))
+
+        self._pop(state)
+        return "".join(outer)
 
     def _included_thing_split(self, tag: str, token: Token, tokens: Sequence[Token], i: int) -> str:
         outer = []
         # since books have no non-include content the toplevel book wrapper will not count
         # towards nesting depth. other types will have at least a title+id heading which
-        # *does* count towards the nesting depth. chapters give a -1 to included sections
+        # *does* count towards the nesting depth. test_chapters give a -1 to included sections
         # mirroring the special handing in _make_hN. sigh.
         hoffset = (
             0 if not self._headings
@@ -529,23 +585,35 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         )
         outer.append(self._maybe_close_partintro())
         fragments : Iterable[Tuple[any, Path]] = token.meta['included']
-        state = self._push(tag, hoffset)
+        into = token.meta['include-args'].get('into-file')
 
+        state = self._push(tag, hoffset)
         toc = TocEntry.of(fragments[0][0][0])
 
         in_dir = self._in_dir
         for included, path in fragments:
-            try:
-                inner = [
-                    self._file_header(toc),
-                    self.render(included),
-                    self._file_footer(toc)
-                ]
-                self._in_dir = (in_dir / path).parent
-                (self._base_path / path.with_suffix(".html")).write_text("".join(inner))
+            inner = [
+                self._file_header(toc),
+                self.render(included),
+                self._file_footer(toc)
+            ]
+            self._in_dir = (in_dir / path).parent
 
-            except Exception as e:
-                raise RuntimeError(f"rendering {path}") from e
+            if Path(path).is_relative_to(Path(in_dir)):
+                sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html").as_posix()
+            else:
+                # The path is not relative, likely it is absolute:
+                # We arbitrary take the basename and write it next to the outfile.
+                sub_file = Path(path).with_suffix(".html").name
+
+            file_path = (self._base_path / sub_file).with_suffix(".html")
+
+            print(f"write file to: {file_path}")
+
+            if not file_path.parent.exists():
+                file_path.parent.mkdir(exist_ok=True)
+
+            file_path.write_text("".join(inner))
 
         self._pop(state)
         return "".join(outer)
@@ -554,7 +622,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         outer, inner = [], []
         # since books have no non-include content the toplevel book wrapper will not count
         # towards nesting depth. other types will have at least a title+id heading which
-        # *does* count towards the nesting depth. chapters give a -1 to included sections
+        # *does* count towards the nesting depth. test_chapters give a -1 to included sections
         # mirroring the special handing in _make_hN. sigh.
         hoffset = (
             0 if not self._headings
@@ -691,16 +759,21 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                     name = html.escape(opt)
                     result.append(XrefTarget(id, f'<code class="option">{name}</code>', name, None, target_file))
             elif bt.type.startswith('included_'):
-                sub_file = bt.meta['include-args'].get('into-file', None)
+                into = bt.meta['include-args'].get('into-file', None)
                 subtyp = bt.type.removeprefix('included_').removesuffix('s')
 
                 for si, (sub, _path) in enumerate(bt.meta['included']):
-                    if self._html_params.split_pages and not sub_file:
-                        sub_file = Path(_path).relative_to(Path(in_file).parent)
-                    elif not self._html_params.split_pages and not sub_file:
-                        sub_file = target_file
-
-                    result += self._collect_ids(sub, in_file, str(sub_file.with_suffix(".html")), subtyp, si == 0 and sub_file != target_file)
+                    if into:
+                        sub_file = into
+                    elif self._html_params.split_pages:
+                        if Path(_path).is_relative_to(Path(in_file).parent):
+                            sub_file = Path(_path).relative_to(Path(in_file).parent).with_suffix(".html").as_posix()
+                        else:
+                            sub_file = Path(_path).with_suffix(".html").name
+                    else:
+                        sub_file = Path(target_file).name
+
+                    result += self._collect_ids(sub, in_file, sub_file, subtyp, si == 0 and sub_file != target_file)
 
             elif bt.type == 'example_open' and (id := cast(str, bt.attrs.get('id', ''))):
                 result.append((id, 'example', tokens[i + 2], target_file, False))
@@ -760,6 +833,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
             for item in xref_queue:
                 try:
                     target = item if isinstance(item, XrefTarget) else self._render_xref(*item)
+                    print(target)
                 except UnresolvedXrefError:
                     if failed:
                         raise
@@ -790,6 +864,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                 )
 
         TocEntry.collect_and_link(self._xref_targets, tokens)
+
         if self._redirects and False:
             self._redirects.validate(self._xref_targets)
             server_redirects = self._redirects.get_server_redirects()
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md
deleted file mode 100644
index cd384ca56fd2..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# chapter 1 {#chapter1}
-
-chapter1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md
deleted file mode 100644
index 543b31ace434..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# chapter 2 {#chapter2}
-
-chapter2
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md
deleted file mode 100644
index 7dcd0149d88c..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md
+++ /dev/null
@@ -1,6 +0,0 @@
-# index {#index}
-## h2
-```{=include=} chapters
-chapter1.md
-chapter2.md
-```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json
deleted file mode 100644
index c52e6b370843..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "index": [
-    "index.html#index"
-  ],
-  "chapter1": [
-    "index.html#chapter1"
-  ],
-  "chapter2": [
-    "index.html#chapter2"
-  ]
-}
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md
new file mode 100644
index 000000000000..cd384ca56fd2
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter1.chapter.md
@@ -0,0 +1,3 @@
+# chapter 1 {#chapter1}
+
+chapter1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md
new file mode 100644
index 000000000000..543b31ace434
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapter2.chapter.md
@@ -0,0 +1,3 @@
+# chapter 2 {#chapter2}
+
+chapter2
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
new file mode 100644
index 000000000000..5231c2820a65
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
@@ -0,0 +1,7 @@
+# Chapters {#chapters}
+
+```{=include=} chapters
+chapter1.chapter.md
+chapter2.chapter.md
+/nix/store/9vqpq87c2jv40r3rc1nmrdkylrkfxnvy-pantheon.md
+```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
new file mode 100644
index 000000000000..3126d9a6e66c
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
@@ -0,0 +1,6 @@
+# index {#index}
+## h2
+
+```{=include=} parts
+chapters/chapters.md
+```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
new file mode 100644
index 000000000000..c52e6b370843
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
@@ -0,0 +1,11 @@
+{
+  "index": [
+    "index.html#index"
+  ],
+  "chapter1": [
+    "index.html#chapter1"
+  ],
+  "chapter2": [
+    "index.html#chapter2"
+  ]
+}
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
index 4e4ed405174d..b75c1a91d53d 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
@@ -18,7 +18,7 @@ def run_test(test_path: Path, md: HTMLConverter):
 def test_chapters(tmp_path: Path):
     """Test adding a new identifier to the source."""
 
-    md = setup_test(Path(__file__).parent / "samples/chapters", tmp_path)
+    md = setup_test(Path(__file__).parent / "samples/test_chapters", tmp_path)
     run_test(tmp_path, md)
 
     for f in tmp_path.iterdir():
