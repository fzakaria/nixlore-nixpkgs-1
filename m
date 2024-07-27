From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] linux/update-mainline: always pick the latest kernel on a branch
Date: Sat, 27 Jul 2024 23:13:18 +0000
Message-ID: <330531.patch.5e5b9e70aa36@nixpkgs.nixlore.dev>
In-Reply-To: <330531@nixpkgs.nixlore.dev>
References: <330531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330531/commits/5e5b9e70aa3623fe70ba3d92ec79bfdfd64a3630
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also clean up stringy version handling a bit

(cherry picked from commit 4363d5a0f58fb6f1e46520e8435efe4620dfc7a4)
---
 .../linux/kernel/update-mainline.py           | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
index bf5001ee378a..79ac283faab6 100755
--- a/pkgs/os-specific/linux/kernel/update-mainline.py
+++ b/pkgs/os-specific/linux/kernel/update-mainline.py
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i python3 -p "python3.withPackages (ps: [ ps.beautifulsoup4 ps.lxml ps.packaging ])"
+from itertools import groupby
 import json
 import os
 import pathlib
@@ -11,7 +12,7 @@ from enum import Enum
 
 from bs4 import BeautifulSoup, NavigableString, Tag
 from packaging.version import parse as parse_version, Version
-from typing import List
+
 
 HERE = pathlib.Path(__file__).parent
 ROOT = HERE.parent.parent.parent.parent
@@ -41,7 +42,7 @@ def parse_release(release: Tag) -> KernelRelease | None:
     except KeyError:
         return None
 
-    version = columns[1].get_text().rstrip(" [EOL]")
+    version = parse_version(columns[1].get_text().rstrip(" [EOL]"))
     date = columns[2].get_text()
     link = columns[3].find("a")
     if link is not None and isinstance(link, Tag):
@@ -59,13 +60,12 @@ def parse_release(release: Tag) -> KernelRelease | None:
     )
 
 
-def get_branch(version: str):
+def get_branch(version: Version):
     # This is a testing kernel.
-    if "rc" in version:
+    if version.is_prerelease:
         return "testing"
     else:
-        major, minor, *_ = version.split(".")
-        return f"{major}.{minor}"
+        return f"{version.major}.{version.minor}"
 
 
 def get_hash(kernel: KernelRelease):
@@ -113,11 +113,11 @@ def main():
 
     oldest_branch = get_oldest_branch()
 
-    for kernel in parsed_releases:
-        branch = get_branch(kernel.version)
+    for (branch, kernels) in groupby(parsed_releases, lambda kernel: get_branch(kernel.version)):
+        kernel = max(kernels, key=lambda kernel: kernel.version)
         nixpkgs_branch = branch.replace(".", "_")
 
-        old_version = all_kernels.get(branch, {}).get("version")
+        old_version = parse_version(all_kernels.get(branch, {}).get("version"))
         if old_version == kernel.version:
             print(f"linux_{nixpkgs_branch}: {kernel.version} is latest, skipping...")
             continue
@@ -144,7 +144,7 @@ def main():
         print(message, file=sys.stderr)
 
         all_kernels[branch] = {
-            "version": kernel.version,
+            "version": str(kernel.version),
             "hash": get_hash(kernel),
         }
 
