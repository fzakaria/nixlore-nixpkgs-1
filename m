From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs/redirects: implement mass move of identifiers
Date: Tue, 27 May 2025 14:35:45 +0000
Message-ID: <411426.patch.d73595ac735b@nixpkgs.nixlore.dev>
In-Reply-To: <411426@nixpkgs.nixlore.dev>
References: <411426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411426/commits/d73595ac735b4ee816c22c77be667ca5c5117e03
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a crude first attempt at piping erronous identifiers from nrd
to the redirects utility. Ideally, nrd could be more modular to simplify
reusing its parsing for these purposes, but this does the trick for the
time being.

Example:
nix-build ./nixos/release.nix -A manual.x86_64-linux 2>&1 | redirects mass-move-content "new-path.html"
---
 .../nixos_render_docs_redirects/__init__.py   | 28 +++++++++++++
 .../src/tests/test_redirects.py               | 42 +++++++++++++++++++
 .../src/nixos_render_docs/manual.py           |  6 ++-
 .../src/nixos_render_docs/redirects.py        | 11 ++++-
 4 files changed, 83 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
index d09849ac4866..69e9bd4bf0f9 100644
--- a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
+++ b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
@@ -26,6 +26,27 @@ def move_content(redirects: dict[str, list[str]], identifier: str, path: str) ->
     redirects[identifier].insert(0, f"{path}#{identifier}")
     return redirects
 
+def mass_move_content(redirects: dict[str, list[str]], path: str) -> dict[str, list[str]]:
+    identifiers=None
+
+    try:
+        print("Reading from stdin, waiting for pipe-able output:")
+        for line in sys.stdin:
+            if "NRD_E_OUTPATH" in line:
+                l=line.split(":")
+                identifiers=json.loads(l[-1])
+                break
+    except KeyboardInterrupt:
+        print(" Exiting mass move utility")
+        return redirects, 0
+
+    if identifiers:
+        for identifier in identifiers:
+            redirects = move_content(redirects, identifier, path)
+    else:
+        identifiers=[]
+
+    return redirects, len(identifiers)
 
 def rename_identifier(
     redirects: dict[str, list[str]],
@@ -77,6 +98,9 @@ def main():
     move_content_cmd.add_argument("identifier", type=str)
     move_content_cmd.add_argument("path", type=str)
 
+    move_content_cmd = commands.add_parser("mass-move-content")
+    move_content_cmd.add_argument("path", type=str)
+
     rename_id_cmd = commands.add_parser("rename-identifier")
     rename_id_cmd.add_argument("old_identifier", type=str)
     rename_id_cmd.add_argument("new_identifier", type=str)
@@ -99,6 +123,10 @@ def main():
             redirects = move_content(redirects, args.identifier, args.path)
             print(f"Moved '{args.identifier}' to the new path: {args.path}")
 
+        elif args.command == "mass-move-content":
+            redirects, count = mass_move_content(redirects, args.path)
+            print(f"Moved {count} identifiers to the new path: {args.path}")
+
         elif args.command == "rename-identifier":
             redirects = rename_identifier(redirects, args.old_identifier, args.new_identifier)
             print(f"Renamed identifier from {args.old_identifier} to {args.new_identifier}")
diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
index ae648d5e26c9..01596b01438f 100644
--- a/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs-redirects/src/tests/test_redirects.py
@@ -1,7 +1,11 @@
 import unittest
+from unittest.mock import patch
+from io import StringIO
+import json
 from nixos_render_docs_redirects import (
     add_content,
     move_content,
+    mass_move_content,
     rename_identifier,
     remove_and_redirect,
     IdentifierExists,
@@ -44,6 +48,44 @@ class RedirectsTestCase(unittest.TestCase):
         with self.assertRaises(IdentifierNotFound):
             move_content(result, "baz", "path.html")
 
+    @patch('sys.stdin', new_callable=StringIO)
+    def test_mass_move_content(self, mock_stdin):
+        initial_redirects = {
+            "foo": ["path/to/foo.html#foo"],
+            "bar": ["path/to/bar.html#bar"],
+            "baz": ["path/to/baz.html#baz"],
+        }
+        final_redirects = {
+            "foo": ["new/path.html#foo", "path/to/foo.html#foo"],
+            "bar": ["new/path.html#bar", "path/to/bar.html#bar"],
+            "baz": ["new/path.html#baz", "path/to/baz.html#baz"],
+        }
+
+        mock_stdin.write(f"""
+        A line
+        Another line
+        NRD_E_OUTPATH:{json.dumps(["foo", "bar", "baz"])}
+        More lines
+        """)
+        mock_stdin.seek(0)
+
+        result, count = mass_move_content(initial_redirects, "new/path.html")
+        self.assertEqual(count, 3)
+        self.assertEqual(list(result.items()), list(final_redirects.items()))
+
+    @patch('sys.stdin', new_callable=StringIO)
+    def test_mass_move_content_wrong_format(self, mock_stdin):
+        mock_stdin.write(f"""
+        A line
+        Another line
+        NRD_E_OUTPATH:"foo", "bar", "baz"
+        More lines
+        """)
+        mock_stdin.seek(0)
+
+        with self.assertRaises(json.decoder.JSONDecodeError):
+            result, count = mass_move_content({}, "")
+
 
     def test_rename_identifier(self):
         initial_redirects = {
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 52b51f63f4d8..0338c498ac11 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -703,6 +703,7 @@ def _build_cli_html(p: argparse.ArgumentParser) -> None:
     p.add_argument('--section-toc-depth', default=0, type=int)
     p.add_argument('--media-dir', default="media", type=Path)
     p.add_argument('--redirects', type=Path)
+    p.add_argument('--redirects-pipe-missing-outpath', default=True)
     p.add_argument('infile', type=Path)
     p.add_argument('outfile', type=Path)
 
@@ -711,13 +712,14 @@ def _run_cli_html(args: argparse.Namespace) -> None:
         redirects = None
         if args.redirects:
             with open(args.redirects) as raw_redirects:
-                redirects = Redirects(json.load(raw_redirects), redirects_script.read())
+                redirects = Redirects(json.load(raw_redirects), redirects_script.read(), 
+                                      args.redirects_pipe_missing_outpath)
 
         md = HTMLConverter(
             args.revision,
             HTMLParameters(args.generator, args.stylesheet, args.script, args.toc_depth,
                            args.chunk_toc_depth, args.section_toc_depth, args.media_dir),
-            json.load(manpage_urls), redirects)
+                           json.load(manpage_urls), redirects)
         md.convert(args.infile, args.outfile)
 
 def build_cli(p: argparse.ArgumentParser) -> None:
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index 1a891a1af238..85f93b96ae23 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -12,13 +12,15 @@ class RedirectsError(Exception):
         divergent_redirects: set[str] = None,
         identifiers_missing_current_outpath: set[str] = None,
         identifiers_without_redirects: set[str] = None,
-        orphan_identifiers: set[str] = None
+        orphan_identifiers: set[str] = None,
+        pipe_missing_outpath: bool = False
     ):
         self.conflicting_anchors = conflicting_anchors or set()
         self.divergent_redirects = divergent_redirects or set()
         self.identifiers_missing_current_outpath = identifiers_missing_current_outpath or set()
         self.identifiers_without_redirects = identifiers_without_redirects or set()
         self.orphan_identifiers = orphan_identifiers or set()
+        self.pipe_missing_outpath = pipe_missing_outpath
 
     def __str__(self):
         error_messages = []
@@ -48,6 +50,9 @@ The first element of an identifier's redirects list must denote its current loca
     If you moved content, add its new location as the first element of the redirects mapping.
     Please update doc/redirects.json or nixos/doc/manual/redirects.json!
 """)
+            if self.pipe_missing_outpath:
+                # grep-able output
+                error_messages.append(f"NRD_E_OUTPATH:{json.dumps(list(self.identifiers_missing_current_outpath))}")
         if self.identifiers_without_redirects:
             error_messages.append(f"""
 Identifiers present in the source must have a mapping in the redirects file.
@@ -99,6 +104,7 @@ Keys of the redirects mapping must correspond to some identifier in the source.
 class Redirects:
     _raw_redirects: dict[str, list[str]]
     _redirects_script: str
+    _pipe_missing_outpath: bool = False
 
     _xref_targets: dict[str, XrefTarget] = field(default_factory=dict)
 
@@ -169,7 +175,8 @@ class Redirects:
                 divergent_redirects=divergent_redirects,
                 identifiers_missing_current_outpath=identifiers_missing_current_outpath,
                 identifiers_without_redirects=identifiers_without_redirects,
-                orphan_identifiers=orphan_identifiers
+                orphan_identifiers=orphan_identifiers,
+                pipe_missing_outpath=self._pipe_missing_outpath
             )
 
         self._xref_targets = xref_targets
