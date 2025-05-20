From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/32] added header/footer
Date: Tue, 20 May 2025 14:26:00 +0000
Message-ID: <409083.patch.cce5e0442e91@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/cce5e0442e91e00974d630ed6c34886a4cff3aa0
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-render-docs/src/nixos_render_docs/manual.py  | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 26b32953c077..4b0cde986c9d 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -517,7 +517,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             return self._included_thing_single_page(tag, token, tokens, i)
 
     def _included_thing_split(self, tag: str, token: Token, tokens: Sequence[Token], i: int) -> str:
-        outer, inner = [], []
+        outer = []
         # since books have no non-include content the toplevel book wrapper will not count
         # towards nesting depth. other types will have at least a title+id heading which
         # *does* count towards the nesting depth. chapters give a -1 to included sections
@@ -532,13 +532,17 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         state = self._push(tag, hoffset)
 
         toc = TocEntry.of(fragments[0][0][0])
-        outer.append(self._file_header(toc))
 
         in_dir = self._in_dir
         for included, path in fragments:
             try:
+                inner = [
+                    self._file_header(toc),
+                    self.render(included),
+                    self._file_footer(toc)
+                ]
                 self._in_dir = (in_dir / path).parent
-                (self._base_path / path.with_suffix(".html")).write_text("".join([self.render(included)]))
+                (self._base_path / path.with_suffix(".html")).write_text("".join(inner))
 
             except Exception as e:
                 raise RuntimeError(f"rendering {path}") from e
