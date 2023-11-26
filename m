From: "Viktor Kronvall" <viktor.kronvall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-render-docs: header and footer as list[str]
Date: Sun, 26 Nov 2023 18:36:00 +0000
Message-ID: <270219.patch.56c455509a0c@nixpkgs.nixlore.dev>
In-Reply-To: <270219@nixpkgs.nixlore.dev>
References: <270219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270219/commits/56c455509a0c8787b3eb83798ee211c39ce0c484
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98ba0aed731dbcb0f1facd29bb9398630adaa141)
---
 .../src/nixos_render_docs/options.py          | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
index 734339c0df64..d0229e074c54 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
@@ -288,8 +288,8 @@ class ManpageConverter(BaseConverter[OptionsManpageRenderer]):
     _links_in_last_description: Optional[list[str]] = None
 
     def __init__(self, revision: str,
-                 header: Path | None,
-                 footer: Path | None,
+                 header: list[str] | None,
+                 footer: list[str] | None,
                  *,
                  # only for parallel rendering
                  _options_by_id: Optional[dict[str, str]] = None):
@@ -353,8 +353,7 @@ class ManpageConverter(BaseConverter[OptionsManpageRenderer]):
         result = []
 
         if self._header is not None:
-            with self._header.open() as f:
-                result += f.read().splitlines()
+            result += self._header
         else:
             result += [
                 r'''.TH "CONFIGURATION\&.NIX" "5" "01/01/1980" "NixOS" "NixOS Reference Pages"''',
@@ -398,8 +397,7 @@ class ManpageConverter(BaseConverter[OptionsManpageRenderer]):
             result.append(".RE")
 
         if self._footer is not None:
-            with self._footer.open() as f:
-                result += f.read().splitlines()
+            result += self._footer
         else:
             result += [
                 r'''.SH "AUTHORS"''',
@@ -623,10 +621,21 @@ def _run_cli_db(args: argparse.Namespace) -> None:
             f.write(md.finalize())
 
 def _run_cli_manpage(args: argparse.Namespace) -> None:
+    header = None
+    footer = None
+
+    if args.header is not None:
+        with args.header.open() as f:
+            header = f.read().splitlines()
+
+    if args.footer is not None:
+        with args.footer.open() as f:
+            footer = f.read().splitlines()
+
     md = ManpageConverter(
         revision = args.revision,
-        header = args.header,
-        footer = args.footer,
+        header = header,
+        footer = footer,
     )
 
     with open(args.infile, 'r') as f:
