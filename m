From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] fix redirect generation path
Date: Tue, 20 May 2025 14:26:13 +0000
Message-ID: <409083.patch.8a3ec7dd93e3@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/8a3ec7dd93e3815bb230d2cbc17d3af3753f227f
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-render-docs/src/nixos_render_docs/html.py   | 9 ++++++++-
 .../ni/nixos-render-docs/src/nixos_render_docs/manual.py | 6 +++---
 .../nixos-render-docs/src/nixos_render_docs/redirects.py | 9 +++++----
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
index 57397209c9a5..4e4600afb796 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
@@ -72,7 +72,14 @@ class HTMLRenderer(Renderer):
             if xref.title:
                 # titles are not attribute-safe on their own, so we need to replace quotes.
                 title = 'title="{}"'.format(xref.title.replace('"', '&quot;'))
-            target, href = "", xref.href_from(self._outfile)
+            # Fixme: self._outfile is not defined in this class
+            # - Define it here instead of in manual.py
+            # - Override this function in manual.py instead
+            if hasattr(self, "_outfile"):
+                target, href = "", xref.href_from(self._outfile)
+            else:
+                target, href = "", xref.href()
+
         return f'<a class="{tag}" href="{href}" {title} {target}>{text}'
     def link_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         return "</a>"
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index c677bf0d17d7..594dfdcf1d09 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -362,7 +362,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 '  </div>',
             ])
 
-        scripts = self._html_params.scripts
+        scripts = list(self._html_params.scripts[:])
         if self._redirects:
             redirects_file_name = f'{toc.target.path.split('.html')[0]}-redirects.js'
             redirects_path = Path(f'{Path(self._base_path)}/{redirects_file_name}')
@@ -372,7 +372,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 redirects_path.parent.mkdir(parents=True, exist_ok=True)
 
             with open(redirects_path.as_posix(), 'w') as file:
-                file.write(self._redirects.get_redirect_script(str(self._outfile)))
+                file.write(self._redirects.get_redirect_script(toc.target.path, str(self._outfile)))
 
             scripts.append(redirects_file_name)
 
@@ -707,7 +707,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
     def convert(self, infile: Path, outfile: Path) -> None:
         self._renderer = ManualHTMLRenderer(
             'book', self._revision, self._html_params, self._manpage_urls, self._xref_targets,
-            self._redirects, infile.parent, outfile.parent, outfile)
+            self._redirects, infile.parent, outfile.parent, Path(outfile.name))
         super().convert(infile, outfile)
 
     def _parse(self, src: str, *, auto_id_prefix: None | str = None) -> list[Token]:
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index ad8c2a12907d..f5439d4f3acb 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -162,7 +162,7 @@ class Redirects:
 
         self._xref_targets = xref_targets
 
-    def get_client_redirects(self, target: str):
+    def get_client_redirects(self, target: str, current_location: str):
         paths_to_target = {src for src, dest in self.get_server_redirects().items() if dest == target}
         client_redirects = {}
         for locations in self._raw_redirects.values():
@@ -172,7 +172,8 @@ class Redirects:
                 path, anchor = location.split('#')
                 if path not in [target, *paths_to_target]:
                     continue
-                client_redirects[anchor] = locations[0]
+                _, id_to_redirect_to = locations[0].split("#")
+                client_redirects[anchor] = self._xref_targets[id_to_redirect_to].href_from(current_location)
         return client_redirects
 
     def get_server_redirects(self):
@@ -183,6 +184,6 @@ class Redirects:
                     server_redirects[location] = self._xref_targets[identifier].path
         return server_redirects
 
-    def get_redirect_script(self, target: str) -> str:
-        client_redirects = self.get_client_redirects(target)
+    def get_redirect_script(self, target: str, current_location: str) -> str:
+        client_redirects = self.get_client_redirects(target, current_location)
         return self._redirects_script.replace('REDIRECTS_PLACEHOLDER', json.dumps(client_redirects))
