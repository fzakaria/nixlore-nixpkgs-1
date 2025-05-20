From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] fix toc in included_thing
Date: Tue, 20 May 2025 14:26:18 +0000
Message-ID: <409083.patch.7a8b87ece1f4@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/7a8b87ece1f43f83d696d1932ed4c04b7ab53a6d
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-render-docs/src/nixos_render_docs/manual.py |  2 +-
 .../src/tests/samples/test_chapters/functions.md      |  0
 .../tests/samples/test_chapters/functions/library.md  |  0
 .../src/tests/samples/test_chapters/index.md          | 11 -----------
 .../src/tests/samples/test_chapters/library.md        |  9 ---------
 .../samples/test_chapters/part1/chapter1.chapter.md   |  9 ++++++++-
 .../src/tests/samples/test_chapters/redirects.json    |  8 ++++++++
 7 files changed, 17 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/functions.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/functions/library.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/library.md

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 618cdc0ffb2e..e3eaaae02a14 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -536,9 +536,9 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         outer = [ self._maybe_close_partintro() ]
 
         if split_pages:
-            toc = TocEntry.of(fragments[0][0][0])
             in_dir = self._in_dir
             for included, path in fragments:
+                toc = TocEntry.of(fragments[0][0][0])
                 assert Path(path).is_relative_to(Path(in_dir)), f"path = {path}, in_dir = {in_dir}"
                 sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html")
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/functions.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/functions.md
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/functions/library.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/functions/library.md
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
deleted file mode 100644
index 116ab1eaebc5..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/index.md
+++ /dev/null
@@ -1,11 +0,0 @@
-# index {#index}
-## h2
-
-```{=include=} parts
-part1/chapters.md
-part2/chapters.md
-```
-
-```{=include=} appendix html:into-file=//appendix.html
-./appendix/appendix.md
-```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/library.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/library.md
deleted file mode 100644
index 7cf43162a260..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/library.md
+++ /dev/null
@@ -1,9 +0,0 @@
-# Nixpkgs Library Functions {#sec-functions-library}
-
-Nixpkgs provides a standard library at `pkgs.lib`, or through `import <nixpkgs/lib>`.
-
-```{=include=} sections auto-id-prefix=auto-generated html:into-file=//functions-lib.html
-/nix/store/qry260fsbrhc03gxcv2wspr1crizy6zi-nixpkgs-lib-docs/asserts.md
-/nix/store/qry260fsbrhc03gxcv2wspr1crizy6zi-nixpkgs-lib-docs/attrsets.md
-/nix/store/qry260fsbrhc03gxcv2wspr1crizy6zi-nixpkgs-lib-docs/lists.md
-```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md
index e56ec45e2c0a..10d146f992e6 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/part1/chapter1.chapter.md
@@ -1,3 +1,10 @@
 # chapter 1 {#p1-chapter1}
 
-p1 chapter1
+## title 1 {#p1-ch1-t1}
+
+a paragraph
+
+## title 2 {#p1-ch1-t2}
+
+
+another paragraph
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
index 3a2524979997..3d2becbb322c 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
@@ -15,6 +15,14 @@
   "p1-chapters": [
     "index.html#p1-chapters"
   ],
+
+  "p1-ch1-t1": [
+    "index.html#p1-chapters"
+  ],
+
+  "p1-ch1-t2": [
+    "index.html#p1-chapters"
+  ],
   "p1-chapter1": [
     "index.html#p1-chapter1"
   ],
