From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scripts/kde/generate-sources: use download.kde.org file listings directly
Date: Thu, 09 Jan 2025 19:00:23 +0000
Message-ID: <372458.patch.65ecf34ce2db@nixpkgs.nixlore.dev>
In-Reply-To: <372458@nixpkgs.nixlore.dev>
References: <372458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372458/commits/65ecf34ce2dbec16f9d348581d31efe58691a42a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/kde/generate-sources.py | 38 +++++++++++++--------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/maintainers/scripts/kde/generate-sources.py b/maintainers/scripts/kde/generate-sources.py
index e7c52368363a..b03ef3cc5f6b 100755
--- a/maintainers/scripts/kde/generate-sources.py
+++ b/maintainers/scripts/kde/generate-sources.py
@@ -5,7 +5,7 @@ import binascii
 import json
 import pathlib
 from typing import Optional
-from urllib.parse import urlparse
+from urllib.parse import urljoin, urlparse
 
 import bs4
 import click
@@ -72,32 +72,42 @@ def main(set: str, version: str, nixpkgs: pathlib.Path, sources_url: Optional[st
 
     if sources_url is None:
         set_url = {
-            "frameworks": "kf",
-            "gear": "releases",
-            "plasma": "plasma",
+            "frameworks": f"frameworks/{version}/",
+            "gear": f"release-service/{version}/src/",
+            "plasma": f"plasma/{version}/",
         }[set]
-        sources_url = f"https://kde.org/info/sources/source-{set_url}-{version}/"
+        sources_url = f"https://download.kde.org/stable/{set_url}"
 
-    sources = httpx.get(sources_url)
+    client = httpx.Client()
+    sources = client.get(sources_url)
     sources.raise_for_status()
     bs = bs4.BeautifulSoup(sources.text, features="html.parser")
 
     results = {}
-    for item in bs.select("tr")[1:]:
-        link = item.select_one("td:nth-child(1) a")
-        assert link
+    for item in bs.select("tr")[3:]:
+        link = item.select_one("td:nth-child(2) a")
+        if not link:
+            continue
 
-        hash = item.select_one("td:nth-child(3) tt")
-        assert hash
+        project_name, version_and_ext = link.text.rsplit("-", maxsplit=1)
 
-        project_name, version = link.text.rsplit("-", maxsplit=1)
         if project_name not in metadata.projects_by_name:
             print(f"Warning: unknown tarball: {project_name}")
 
+        if version_and_ext.endswith(".sig"):
+            continue
+
+        version = version_and_ext.removesuffix(".tar.xz")
+
+        url = urljoin(sources_url, link.attrs["href"])
+
+        hash = client.get(url + ".sha256").text.split(" ", maxsplit=1)[0]
+        assert hash
+
         results[project_name] = {
             "version": version,
-            "url": "mirror://kde" + urlparse(link.attrs["href"]).path,
-            "hash": to_sri(hash.text)
+            "url": "mirror://kde" + urlparse(url).path,
+            "hash": to_sri(hash)
         }
 
         pkg_dir = set_dir / project_name
