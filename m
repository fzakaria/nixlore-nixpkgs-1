From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] rework js redirect
Date: Tue, 20 May 2025 14:26:21 +0000
Message-ID: <409083.patch.9c1e22dd8c1d@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/9c1e22dd8c1dd4d589fd5a0bb01f316e2dd3efbb
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-render-docs/src/nixos_render_docs/redirects.py   | 6 ++++--
 .../src/tests/samples/test_chapters/redirects.json         | 2 +-
 .../ni/nixos-render-docs/src/tests/test_split_pages.py     | 7 +++++--
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index f5439d4f3acb..afd73648d42a 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -185,5 +185,7 @@ class Redirects:
         return server_redirects
 
     def get_redirect_script(self, target: str, current_location: str) -> str:
-        client_redirects = self.get_client_redirects(target, current_location)
-        return self._redirects_script.replace('REDIRECTS_PLACEHOLDER', json.dumps(client_redirects))
+        # client_redirects = self.get_client_redirects(target, current_location)
+        id_to_location = { id:xref.path for (id, xref) in self._xref_targets.items() }
+        script = self._redirects_script.replace("LOCATION_PLACEHOLDER", current_location)
+        return script.replace('REDIRECTS_PLACEHOLDER', json.dumps(id_to_location))
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
index 3d2becbb322c..6294e4d36726 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
@@ -9,7 +9,7 @@
     "index.html#p2-chapter4"
   ],
   "p2-chapter4": [
-    "index.html#p2-chapter4",
+    "part2/chapter4.chapter.html#p2-chapter4",
     "index.html#old-chapter2"
   ],
   "p1-chapters": [
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
index 4665045e6fa5..5225c64e76c3 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
@@ -3,14 +3,17 @@ import unittest
 import shutil
 from pathlib import Path
 
+import nixos_render_docs
 from nixos_render_docs.manual import HTMLConverter, HTMLParameters
 from nixos_render_docs.redirects import Redirects, RedirectsError
 
 
 def setup_test(sample_path: Path, test_path: Path):
     shutil.copytree(sample_path, test_path, dirs_exist_ok=True)
-    redirects = Redirects(json.loads((test_path / "redirects.json").open().read()), '')
-    return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), True), {}, redirects)
+
+    with open(Path(nixos_render_docs.__file__).parent / "redirects.js") as redirects_script:
+        redirects = Redirects(json.loads((test_path / "redirects.json").open().read()), redirects_script.read())
+        return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path(""), True), {}, redirects)
 
 def run_test(test_path: Path, md: HTMLConverter):
     md.convert(test_path / 'index.md', test_path / 'index.html')
