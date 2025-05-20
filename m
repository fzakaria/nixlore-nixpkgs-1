From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/32] start fixing tests
Date: Tue, 20 May 2025 14:26:02 +0000
Message-ID: <409083.patch.31690b14d4e5@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/31690b14d4e5312ce4f6d57353bf94de5f6d3b19
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/html.py              | 18 +++++++++---------
 .../src/nixos_render_docs/manual.py            |  2 +-
 .../src/tests/test_auto_id_prefix.py           |  6 +++---
 .../src/tests/test_redirects.py                |  2 +-
 4 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
index cb5f63ef2469..3e4ff1aedb7a 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
@@ -64,15 +64,15 @@ class HTMLRenderer(Renderer):
     def link_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         href = escape(cast(str, token.attrs['href']), True)
         tag, title, target, text = "link", "", 'target="_top"', ""
-        # if href.startswith('#'):
-        #     if not (xref := self._xref_targets.get(href[1:])):
-        #         raise UnresolvedXrefError(f"bad local reference, id {href} not known")
-        #     if tokens[i + 1].type == 'link_close':
-        #         tag, text = "xref", xref.title_html
-        #     if xref.title:
-        #         # titles are not attribute-safe on their own, so we need to replace quotes.
-        #         title = 'title="{}"'.format(xref.title.replace('"', '&quot;'))
-        #     target, href = "", xref.href()
+        if href.startswith('#'):
+            if not (xref := self._xref_targets.get(href[1:])):
+                raise UnresolvedXrefError(f"bad local reference, id {href} not known")
+            if tokens[i + 1].type == 'link_close':
+                tag, text = "xref", xref.title_html
+            if xref.title:
+                # titles are not attribute-safe on their own, so we need to replace quotes.
+                title = 'title="{}"'.format(xref.title.replace('"', '&quot;'))
+            target, href = "", xref.href()
         return f'<a class="{tag}" href="{href}" {title} {target}>{text}'
     def link_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         return "</a>"
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index a3919f0c1b0b..869c5581f9fb 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -865,7 +865,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
 
         TocEntry.collect_and_link(self._xref_targets, tokens)
 
-        if self._redirects and False:
+        if self._redirects:
             self._redirects.validate(self._xref_targets)
             server_redirects = self._redirects.get_server_redirects()
             with open(outfile.parent / '_redirects', 'w') as server_redirects_file:
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_auto_id_prefix.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_auto_id_prefix.py
index 6fb706bad5ac..d7044325636a 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_auto_id_prefix.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_auto_id_prefix.py
@@ -10,7 +10,7 @@ def set_prefix(token: Token, ident: str) -> None:
 
 
 def test_auto_id_prefix_simple() -> None:
-    md = HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path("")), {})
+    md = HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), False), {})
 
     src = f"""
 # title
@@ -31,7 +31,7 @@ def test_auto_id_prefix_simple() -> None:
 
 
 def test_auto_id_prefix_repeated() -> None:
-    md = HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path("")), {})
+    md = HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), False), {})
 
     src = f"""
 # title
@@ -57,7 +57,7 @@ def test_auto_id_prefix_repeated() -> None:
     ]
 
 def test_auto_id_prefix_maximum_nested() -> None:
-    md = HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path("")), {})
+    md = HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), False), {})
 
     src = f"""
 # h1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
index 56077b90014b..81997558e396 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
@@ -20,7 +20,7 @@ class TestRedirects(unittest.TestCase):
                 infile.write(content)
 
         redirects = Redirects({"redirects-test-suite": ["index.html#redirects-test-suite"]} | raw_redirects, '')
-        return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path("")), {}, redirects)
+        return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), False), {}, redirects)
 
     def run_test(self, md: HTMLConverter):
         md.convert(Path(__file__).parent / 'index.md', Path(__file__).parent / 'index.html')
