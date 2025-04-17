From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] maintainers/scripts/kde: support updating cargoDeps
Date: Thu, 17 Apr 2025 11:38:37 +0000
Message-ID: <399446.patch.6045aeb8e014@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446/commits/6045aeb8e0144f51e3f717ea887e147d58e0d080
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/kde/generate-sources.py | 26 +++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/kde/generate-sources.py b/maintainers/scripts/kde/generate-sources.py
index e4241cced120..9511bfdbc5b8 100755
--- a/maintainers/scripts/kde/generate-sources.py
+++ b/maintainers/scripts/kde/generate-sources.py
@@ -1,10 +1,10 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p "python3.withPackages(ps: [ ps.beautifulsoup4 ps.click ps.httpx ps.jinja2 ps.packaging ps.pyyaml ])"
+#!nix-shell -i python3 -p "python3.withPackages(ps: [ ps.beautifulsoup4 ps.click ps.httpx ps.jinja2 ps.packaging ps.pyyaml ])" nix-update
 import base64
 import binascii
 import json
 import pathlib
-from typing import Optional
+import subprocess
 from urllib.parse import urljoin, urlparse
 
 import bs4
@@ -30,7 +30,13 @@ ROOT_TEMPLATE = jinja2.Template('''
   {{ p }} = callPackage ./{{ p }} { };
   {%- endfor %}
 }
-'''.strip());
+'''.strip())
+
+PROJECTS_WITH_RUST = {
+    "akonadi-search",
+    "angelfish",
+    "kdepim-addons",
+}
 
 def to_sri(hash):
     raw = binascii.unhexlify(hash)
@@ -65,7 +71,7 @@ def to_sri(hash):
     type=str,
     default=None,
 )
-def main(set: str, version: str, nixpkgs: pathlib.Path, sources_url: Optional[str]):
+def main(set: str, version: str, nixpkgs: pathlib.Path, sources_url: str | None):
     root_dir = nixpkgs / "pkgs/kde"
     set_dir = root_dir / set
     generated_dir = root_dir / "generated"
@@ -119,6 +125,18 @@ def main(set: str, version: str, nixpkgs: pathlib.Path, sources_url: Optional[st
 
         pkg_dir = set_dir / project_name
         pkg_file = pkg_dir / "default.nix"
+
+        if project_name in PROJECTS_WITH_RUST:
+            print(f"Updating cargoDeps hash for {set}/{project_name}...")
+            subprocess.run([
+                "nix-update",
+                f"kdePackages.{project_name}",
+                "--version",
+                "skip",
+                "--override-filename",
+                pkg_file
+            ])
+
         if not pkg_file.exists():
             print(f"Generated new package: {set}/{project_name}")
             pkg_dir.mkdir(parents=True, exist_ok=True)
