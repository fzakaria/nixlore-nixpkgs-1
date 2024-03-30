From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosOptionsDoc.optionsMarkdown: init with anchors
Date: Sat, 30 Mar 2024 19:06:14 +0000
Message-ID: <300309.patch.640f2068a7b9@nixpkgs.nixlore.dev>
In-Reply-To: <300309@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309/commits/640f2068a7b9d0034f376f6d10efb87a82d57f92
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new optionsMarkdown, that's compatible with the HTML
(and DocBook) outputs.

This needs anchor syntax, which is not part of the CommonMark
specification, as of version 0.31.2.
---
 nixos/lib/make-options-doc/default.nix        | 17 +++++++++
 .../src/nixos_render_docs/options.py          | 35 +++++++++++++++++--
 2 files changed, 49 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 284934a7608e..69e531800bed 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -46,6 +46,8 @@
 # deprecated since 23.11.
 # TODO remove in a while.
 , markdownByDefault ? true
+# Whether to enable anchors in `optionsMarkdown`
+, markdownAnchors ? true
 }:
 
 assert markdownByDefault && ! allowDocBook;
@@ -106,6 +108,21 @@ in rec {
       $out
   '';
 
+  # CommonMark + requested extensions.
+  # anchors are enabled by default, but any new extensions should probably be disabled by default.
+  optionsMarkdown = pkgs.runCommand "options.md" {
+    nativeBuildInputs = [ pkgs.nixos-render-docs ];
+  } ''
+    nixos-render-docs -j $NIX_BUILD_CORES options commonmark \
+      --manpage-urls ${pkgs.path + "/doc/manpage-urls.json"} \
+      --revision ${lib.escapeShellArg revision}${
+        lib.optionalString markdownAnchors '' \
+          --render-anchors \
+          --anchor-prefix ${lib.escapeShellArg optionIdPrefix}''} \
+      ${optionsJSON}/share/doc/nixos/options.json \
+      $out
+  '';
+
   optionsCommonMark = pkgs.runCommand "options.md" {
     nativeBuildInputs = [ pkgs.nixos-render-docs ];
   } ''
diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
index 9a00da567fa9..f9baeb984f57 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
@@ -410,12 +410,30 @@ class ManpageConverter(BaseConverter[OptionsManpageRenderer]):
 class OptionsCommonMarkRenderer(OptionDocsRestrictions, CommonMarkRenderer):
     pass
 
+_id_translate_table = {
+    ord('*'): ord('_'),
+    ord('<'): ord('_'),
+    ord(' '): ord('_'),
+    ord('>'): ord('_'),
+    ord('['): ord('_'),
+    ord(']'): ord('_'),
+    ord(':'): ord('_'),
+    ord('"'): ord('_'),
+}
+def to_id(s: str) -> str:
+    return s.translate(_id_translate_table)
+
+
 class CommonMarkConverter(BaseConverter[OptionsCommonMarkRenderer]):
     __option_block_separator__ = ""
+    _render_anchors: bool
+    _anchor_prefix: str
 
-    def __init__(self, manpage_urls: Mapping[str, str], revision: str):
+    def __init__(self, manpage_urls: Mapping[str, str], revision: str, render_anchors: bool = False, anchor_prefix: str = "opt-"):
         super().__init__(revision)
         self._renderer = OptionsCommonMarkRenderer(manpage_urls)
+        self._render_anchors = render_anchors
+        self._anchor_prefix = anchor_prefix
 
     def _parallel_render_prepare(self) -> Any:
         return (self._renderer._manpage_urls, self._revision)
@@ -437,11 +455,15 @@ class CommonMarkConverter(BaseConverter[OptionsCommonMarkRenderer]):
     def _decl_def_footer(self) -> list[str]:
         return []
 
+    def make_id (self, loc: list[str]) -> str:
+        return '.'.join([to_id(x) for x in loc])
+
     def finalize(self) -> str:
         result = []
 
         for (name, opt) in self._sorted_options():
-            result.append(f"## {md_escape(name)}\n")
+            anchor_syntax = " {#" + self._anchor_prefix + self.make_id(opt.loc) + "}" if self._render_anchors else ""
+            result.append(f"## {md_escape(name)}{anchor_syntax}\n")
             result += opt.lines
             result.append("\n\n")
 
@@ -597,6 +619,8 @@ def _build_cli_manpage(p: argparse.ArgumentParser) -> None:
 def _build_cli_commonmark(p: argparse.ArgumentParser) -> None:
     p.add_argument('--manpage-urls', required=True)
     p.add_argument('--revision', required=True)
+    p.add_argument('--render-anchors', action=argparse.BooleanOptionalAction)
+    p.add_argument('--anchor-prefix', default="opt-")
     p.add_argument("infile")
     p.add_argument("outfile")
 
@@ -645,7 +669,12 @@ def _run_cli_manpage(args: argparse.Namespace) -> None:
 
 def _run_cli_commonmark(args: argparse.Namespace) -> None:
     with open(args.manpage_urls, 'r') as manpage_urls:
-        md = CommonMarkConverter(json.load(manpage_urls), revision = args.revision)
+        md = CommonMarkConverter(json.load(
+            manpage_urls),
+            revision = args.revision,
+            render_anchors = args.render_anchors,
+            anchor_prefix = args.anchor_prefix
+        )
 
         with open(args.infile, 'r') as f:
             md.add_options(json.load(f))
