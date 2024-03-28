From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-python-libraries: filter yanked PyPi releases
Date: Thu, 28 Mar 2024 02:26:33 +0000
Message-ID: <299632.patch.2ebed9455c63@nixpkgs.nixlore.dev>
In-Reply-To: <299632@nixpkgs.nixlore.dev>
References: <299632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299632/commits/2ebed9455c633b53d487641fb9fc8ca6456f63cd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../update-python-libraries.py                     | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
index 9e46a11141a6..1cf12b198f59 100755
--- a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
+++ b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
@@ -19,7 +19,7 @@ import os
 import re
 import subprocess
 from concurrent.futures import ThreadPoolExecutor as Pool
-from typing import Any, Optional
+from typing import Any, Dict, List, Optional
 
 import requests
 from packaging.specifiers import SpecifierSet
@@ -210,12 +210,22 @@ def _determine_latest_version(current_version, target, versions):
     return (max(sorted(versions))).raw_version
 
 
+def _filter_yanked_versions(releases: Dict[str, List]) -> List[str]:
+    versions = []
+    for version, files in releases.items():
+        valid_files = [file for file in files if not file["yanked"]]
+        if not valid_files:
+            continue
+        versions.append(version)
+    return versions
+
+
 def _get_latest_version_pypi(attr_path, package, extension, current_version, target):
     """Get latest version and hash from PyPI."""
     url = "{}/{}/json".format(INDEX, package)
     json = _fetch_page(url)
 
-    versions = json["releases"].keys()
+    versions = _filter_yanked_versions(json["releases"])
     version = _determine_latest_version(current_version, target, versions)
 
     try:
