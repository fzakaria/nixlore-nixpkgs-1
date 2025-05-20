From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] Fix _collect_ids for into redirect with split files
Date: Tue, 20 May 2025 14:26:25 +0000
Message-ID: <409083.patch.3e166129fc7a@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/3e166129fc7a8285911ddbc307748a6dc789fa59
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-render-docs/src/nixos_render_docs/manual.py | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index f09b693dd170..7d827f849e75 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -683,7 +683,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
 
     # xref | (id, type, heading inlines, file, starts new file)
     def _collect_ids(self, tokens: Sequence[Token], in_file: str, target_file: str, typ: str, file_changed: bool
-                     , into_file_contexte: bool) -> list[XrefTarget | tuple[str, str, Token, str, bool]]:
+                     , into_file_context: bool) -> list[XrefTarget | tuple[str, str, Token, str, bool]]:
         result: list[XrefTarget | tuple[str, str, Token, str, bool]] = []
         # collect all IDs and their xref substitutions. headings are deferred until everything
         # has been parsed so we can resolve links in headings. if that's even used anywhere.
@@ -700,11 +700,10 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
             elif bt.type.startswith('included_'):
                 into = bt.meta['include-args'].get('into-file', None)
                 subtyp = bt.type.removeprefix('included_').removesuffix('s')
-
                 for si, (sub, _path) in enumerate(bt.meta['included']):
                     if into:
                         sub_file = into
-                    elif self._html_params.split_pages and not into_file_contexte:
+                    elif self._html_params.split_pages and not into_file_context:
                         if Path(_path).is_relative_to(Path(in_file).parent):
                             sub_file = Path(_path).relative_to(Path(in_file).parent).with_suffix(".html").as_posix()
                         else:
@@ -712,7 +711,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                     else:
                         sub_file = target_file
 
-                    result += self._collect_ids(sub, in_file, sub_file, subtyp, si == 0 and sub_file != target_file, into or False)
+                    result += self._collect_ids(sub, in_file, sub_file, subtyp, si == 0 and sub_file != target_file, into or into_file_context)
 
             elif bt.type == 'example_open' and (id := cast(str, bt.attrs.get('id', ''))):
                 result.append((id, 'example', tokens[i + 2], target_file, False))
@@ -724,7 +723,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                 result.append(XrefTarget(id, "???", None, None, target_file))
             elif bt.type == 'inline':
                 assert bt.children is not None
-                result += self._collect_ids(bt.children, in_file, target_file, typ, False, into_file_contexte)
+                result += self._collect_ids(bt.children, in_file, target_file, typ, False, into_file_context)
             elif id := cast(str, bt.attrs.get('id', '')):
                 # anchors and examples have no titles we could use, but we'll have to put
                 # *something* here to communicate that there's no title.
