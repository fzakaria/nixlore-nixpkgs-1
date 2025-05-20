From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] relative path also works for style and js
Date: Tue, 20 May 2025 14:26:09 +0000
Message-ID: <409083.patch.684c60debe92@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/684c60debe92e8b114205240d3c5084fea24c5ee
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix                  |  2 +-
 .../src/nixos_render_docs/manual.py           | 20 +++++--------------
 .../src/nixos_render_docs/manual_structure.py | 20 ++-----------------
 .../src/nixos_render_docs/utils.py            | 20 +++++++++++++++++++
 4 files changed, 28 insertions(+), 34 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index e386013e4b91..19628e0ab26c 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -115,7 +115,7 @@ let
     substituteInPlace ./configuration/configuration.md \
       --replace-fail \
           '@MODULE_CHAPTERS@' \
-          ${escapeShellArg (concatMapStringsSep "\n" (p: "${p.value}") config.meta.doc)}
+          ${escapeShellArg (concatMapStringsSep "\n" (p: builtins.baseNameOf "${p.value}") config.meta.doc)}
 
     substituteInPlace ./nixos-options.md \
       --replace-fail \
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 00ac2321b830..e0ec05bd3ec8 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -18,6 +18,7 @@ from .manual_structure import check_structure, FragmentType, is_include, make_xm
 from .md import Converter, Renderer
 from .redirects import Redirects
 from .src_error import SrcError
+from .utils import relative_path_from
 
 class BaseConverter(Converter[md.TR], Generic[md.TR]):
     # per-converter configuration for ns:arg=value arguments to include blocks, following
@@ -382,9 +383,9 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             ' <head>',
             '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />',
             f' <title>{toc.target.title}</title>',
-            "".join((f'<link rel="stylesheet" type="text/css" href="{html.escape(style, True)}" />'
+            "".join((f'<link rel="stylesheet" type="text/css" href="{html.escape(relative_path_from(toc.target.path, style), True)}" />'
                      for style in self._html_params.stylesheets)),
-            "".join((f'<script src="{html.escape(script, True)}" type="text/javascript"></script>'
+            "".join((f'<script src="{html.escape(relative_path_from(toc.target.path, script), True)}" type="text/javascript"></script>'
                      for script in scripts)),
             f' <meta name="generator" content="{html.escape(self._html_params.generator, True)}" />',
             f' <link rel="home" href="{home.target.href_from(toc.target)}" title="{home.target.title}" />' if home.target.href() else "",
@@ -543,21 +544,11 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 ]
                 self._in_dir = (in_dir / path).parent
 
-
-                print("laaaaaaaa: ", self._in_dir, in_dir, state[4], (in_dir / path))
-                print(f"current path: {self._in_dir}, file path: {path}")
-
-                if Path(path).is_relative_to(Path(in_dir)):
-                    sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html").as_posix()
-                else:
-                    # The path is not relative, likely it is absolute:
-                    # We arbitrary take the basename and write it next to the outfile.
-                    sub_file = Path(path).with_suffix(".html").name
+                assert Path(path).is_relative_to(Path(in_dir))
+                sub_file = Path(path).relative_to(Path(in_dir)).with_suffix(".html").as_posix()
 
                 file_path = (self._base_path / sub_file).with_suffix(".html")
 
-                print(f"2) write file to: {file_path}")
-
                 if not file_path.parent.exists():
                     file_path.parent.mkdir(exist_ok=True)
 
@@ -583,7 +574,6 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 (self._base_path / into).write_text("".join(inner))
 
         self._pop(state)
-        print(f"and popped: {self._in_dir}")
         return "".join(outer)
 
     def _included_thing_split(self, tag: str, token: Token, tokens: Sequence[Token], i: int) -> str:
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py
index 9a39df9fccaa..610ead34c72b 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual_structure.py
@@ -11,6 +11,7 @@ from markdown_it.token import Token
 
 from .utils import Freezeable
 from .src_error import SrcError
+from .utils import Freezeable, relative_path_from
 
 # FragmentType is used to restrict structural include blocks.
 FragmentType = Literal['preface', 'part', 'chapter', 'section', 'appendix']
@@ -135,24 +136,7 @@ class XrefTarget:
     drop_target: bool = False
 
     def href_from(self, origin: XrefTarget) -> str:
-        path_to = Path(origin.path)
-        path_from = Path(self.path)
-
-        # print("looking for path to reach {} from {}".format(path_from, path_to))
-
-        nb_back = 0
-        while not path_from.is_relative_to(path_to.parent):
-            # print("step: ", path_from, path_to)
-
-            path_to = path_to.parent
-            nb_back += 1
-
-        backtrack = "/".join([".." for _ in range(0, nb_back)])
-
-        path = backtrack / path_from.relative_to(path_to.parent)
-
-        # path = "" if self.drop_target else html.escape(self.path, True)
-
+        path = relative_path_from(origin.path, self.path)
         return path if self.drop_fragment else f"{path}#{html.escape(self.id, True)}"
 
     def href(self) -> str:
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py
index 3377d1fa4fe1..6a5a2dad715a 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py
@@ -1,4 +1,5 @@
 from typing import Any
+from pathlib import Path
 
 _frozen_classes: dict[type, type] = {}
 
@@ -19,3 +20,22 @@ class Freezeable:
             })
             _frozen_classes[cls] = frozen
         self.__class__ = frozen
+
+def relative_path_from(origin: str, to: str) -> str:
+    path_to = Path(origin)
+    path_from = Path(to)
+
+    if path_to.root != path_from.root:
+        path_to = path_to.absolute()
+        path_from = path_from.absolute()
+
+    nb_back = 0
+    while not path_from.is_relative_to(path_to.parent):
+        print(path_to, path_from)
+
+        path_to = path_to.parent
+        nb_back += 1
+
+    backtrack = "/".join([".." for _ in range(0, nb_back)])
+
+    return str(backtrack / path_from.relative_to(path_to.parent))
