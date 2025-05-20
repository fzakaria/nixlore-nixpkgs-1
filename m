From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] add a class content to padd content in the midle
Date: Tue, 20 May 2025 14:26:10 +0000
Message-ID: <409083.patch.61671fcc542f@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/61671fcc542f5e133347f937f94430aa8486d6f0
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css                                               | 1 +
 nixos/doc/manual/default.nix                                | 2 +-
 .../ni/nixos-render-docs/src/nixos_render_docs/manual.py    | 6 +++++-
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/doc/style.css b/doc/style.css
index a4bb35d923b4..bcb36eebb631 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -7,6 +7,7 @@ body {
   margin: 0;
 }
 
+.content,
 .book,
 .appendix {
   margin: auto;
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 19628e0ab26c..410aa1eac13b 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -200,8 +200,8 @@ rec {
           --script ./anchor.min.js \
           --script ./anchor-use.js \
           --toc-depth 1 \
-          --chunk-toc-depth 1 \
           --into-pages \
+          --chunk-toc-depth 1 \
           ./manual.md \
           $dst/${common.indexPath}
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index e0ec05bd3ec8..cfa7eb73979d 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -539,8 +539,10 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             for included, path in fragments:
                 inner = [
                     self._file_header(toc),
+                    '<div class="content">',
                     self.render(included),
-                    self._file_footer(toc)
+                    '</div>',
+                    self._file_footer(toc),
                 ]
                 self._in_dir = (in_dir / path).parent
 
@@ -559,6 +561,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             if into:
                 toc = TocEntry.of(fragments[0][0][0])
                 inner.append(self._file_header(toc))
+                inner.append('<div class="content">')
                 # we do not set _hlevel_offset=0 because docbook didn't either.
             else:
                 inner = outer
@@ -570,6 +573,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 except Exception as e:
                     raise RuntimeError(f"rendering {path}") from e
             if into:
+                inner.append('</div>')
                 inner.append(self._file_footer(toc))
                 (self._base_path / into).write_text("".join(inner))
 
