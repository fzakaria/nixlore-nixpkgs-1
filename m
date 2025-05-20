From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] cleaning and more complexe test example
Date: Tue, 20 May 2025 14:26:14 +0000
Message-ID: <409083.patch.4b9bf475b463@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/4b9bf475b463dee700614384115a227ee3bf8289
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/manual.py           | 85 +------------------
 .../tests/samples/test_chapters/appendix.md   |  3 -
 .../src/tests/samples/test_chapters/index.md  |  2 +-
 .../test_chapters/part2/chapter1.chapter.md   |  3 -
 .../test_chapters/part2/chapter2.chapter.md   |  3 -
 .../samples/test_chapters/part2/chapters.md   |  4 +-
 .../samples/test_chapters/redirects.json      | 18 ++--
 7 files changed, 15 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 594dfdcf1d09..e4fb3b715e31 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -538,7 +538,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             toc = TocEntry.of(fragments[0][0][0])
             in_dir = self._in_dir
             for included, path in fragments:
-                assert Path(path).is_relative_to(Path(in_dir))
+                assert Path(path).is_relative_to(Path(in_dir)), f"path = {path}, in_dir = {in_dir}"
                 sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html")
 
                 state = self._push(tag, hoffset, sub_file)
@@ -588,89 +588,6 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
 
         return "".join(outer)
 
-    def _included_thing_split(self, tag: str, token: Token, tokens: Sequence[Token], i: int) -> str:
-        outer = []
-        # since books have no non-include content the toplevel book wrapper will not count
-        # towards nesting depth. other types will have at least a title+id heading which
-        # *does* count towards the nesting depth. test_chapters give a -1 to included sections
-        # mirroring the special handing in _make_hN. sigh.
-        hoffset = (
-            0 if not self._headings
-            else self._headings[-1].level - 1 if self._toplevel_tag == 'chapter'
-            else self._headings[-1].level
-        )
-        outer.append(self._maybe_close_partintro())
-        fragments : Iterable[Tuple[any, Path]] = token.meta['included']
-        into = token.meta['include-args'].get('into-file')
-
-        state = self._push(tag, hoffset)
-        toc = TocEntry.of(fragments[0][0][0])
-
-        in_dir = self._in_dir
-
-
-        for included, path in fragments:
-            inner = [
-                self._file_header(toc),
-                self.render(included),
-                self._file_footer(toc)
-            ]
-
-            self._in_dir = (in_dir / path).parent
-
-            if Path(path).is_relative_to(Path(in_dir)):
-                sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html").as_posix()
-            else:
-                # The path is not relative, likely it is absolute:
-                # We arbitrary take the basename and write it next to the outfile.
-                sub_file = Path(path).with_suffix(".html").name
-
-            file_path = (self._base_path / sub_file).with_suffix(".html")
-
-            print(f"1) write file to: {file_path}")
-
-            if not file_path.parent.exists():
-                file_path.parent.mkdir(exist_ok=True)
-
-            file_path.write_text("".join(inner))
-
-        self._pop(state)
-        return "".join(outer)
-
-    def _included_thing_single_page(self, tag: str, token: Token, tokens: Sequence[Token], i: int) -> str:
-        outer, inner = [], []
-        # since books have no non-include content the toplevel book wrapper will not count
-        # towards nesting depth. other types will have at least a title+id heading which
-        # *does* count towards the nesting depth. test_chapters give a -1 to included sections
-        # mirroring the special handing in _make_hN. sigh.
-        hoffset = (
-            0 if not self._headings
-            else self._headings[-1].level - 1 if self._toplevel_tag == 'chapter'
-            else self._headings[-1].level
-        )
-        outer.append(self._maybe_close_partintro())
-        into = token.meta['include-args'].get('into-file')
-        fragments = token.meta['included']
-        state = self._push(tag, hoffset)
-        if into:
-            toc = TocEntry.of(fragments[0][0][0])
-            inner.append(self._file_header(toc))
-            # we do not set _hlevel_offset=0 because docbook didn't either.
-        else:
-            inner = outer
-        in_dir = self._in_dir
-        for included, path in fragments:
-            try:
-                self._in_dir = (in_dir / path).parent
-                inner.append(self.render(included))
-            except Exception as e:
-                raise RuntimeError(f"rendering {path}") from e
-        if into:
-            inner.append(self._file_footer(toc))
-            (self._base_path / into).write_text("".join(inner))
-        self._pop(state)
-        return "".join(outer)
-
     def included_options(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         conv = options.HTMLConverter(self._manpage_urls, self._revision,
                                      token.meta['list-id'], token.meta['id-prefix'],
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md
deleted file mode 100644
index 042b4d9e6b9f..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/appendix.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# appendix {#appendix}
-
-content
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
index 3a022bf35335..116ab1eaebc5 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
@@ -7,5 +7,5 @@ part2/chapters.md
 ```
 
 ```{=include=} appendix html:into-file=//appendix.html
-appendix.md
+./appendix/appendix.md
 ```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md
deleted file mode 100644
index ad096b185811..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter1.chapter.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# chapter 1 {#p2-chapter1}
-
-p2 chapter1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md
deleted file mode 100644
index 49ecbd6827b9..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapter2.chapter.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# chapter 2 {#p2-chapter2}
-
-p2 chapter2 [link to p1](#p1-chapter1)
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md
index dfe2019448e6..c048d26f0ed1 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part2/chapters.md
@@ -1,6 +1,6 @@
 # Chapters {#p2-chapters}
 
 ```{=include=} chapters
-chapter1.chapter.md
-chapter2.chapter.md
+chapter3.chapter.md
+chapter4.chapter.md
 ```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
index bdb5488a9b8e..3a2524979997 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
@@ -3,24 +3,28 @@
     "index.html#index"
   ],
   "p2-chapters": [
-    "index.html#chapters"
+    "index.html#p2-chapters"
   ],
-  "p2-chapter1": [
-    "index.html#chapter1"
+  "p2-chapter3": [
+    "index.html#p2-chapter4"
   ],
-  "p2-chapter2": [
-    "index.html#chapter2"
+  "p2-chapter4": [
+    "index.html#p2-chapter4",
+    "index.html#old-chapter2"
   ],
   "p1-chapters": [
-    "index.html#chapters"
+    "index.html#p1-chapters"
   ],
   "p1-chapter1": [
-    "index.html#chapter1"
+    "index.html#p1-chapter1"
   ],
   "p1-chapter2": [
     "index.html#chapter2"
   ],
   "appendix": [
     "appendix.html#appendix"
+  ],
+  "appendix-1": [
+    "appendix.html#appendix"
   ]
 }
