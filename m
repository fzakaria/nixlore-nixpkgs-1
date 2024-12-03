From: "Adam Rizkalla" <adam@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix dt overlay filter glob match
Date: Tue, 03 Dec 2024 06:19:16 +0000
Message-ID: <361336.patch.7d80fbe1fd33@nixpkgs.nixlore.dev>
In-Reply-To: <361336@nixpkgs.nixlore.dev>
References: <361336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361336/commits/7d80fbe1fd3386a69a87a2a3494d24708946041b
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/device-tree/apply_overlays.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/device-tree/apply_overlays.py b/pkgs/os-specific/linux/device-tree/apply_overlays.py
index 307c00fa7863..7b15c22d49aa 100644
--- a/pkgs/os-specific/linux/device-tree/apply_overlays.py
+++ b/pkgs/os-specific/linux/device-tree/apply_overlays.py
@@ -1,5 +1,6 @@
 from argparse import ArgumentParser
 from dataclasses import dataclass
+from fnmatch import fnmatch
 from functools import cached_property
 import json
 from pathlib import Path
@@ -80,7 +81,7 @@ def main():
         dt_compatible = get_compatible(dt)
 
         for overlay in overlays_data:
-            if overlay.filter and overlay.filter not in str(rel_path):
+            if overlay.filter and not fnmatch(rel_path, overlay.filter):
                 print(f"  Skipping overlay {overlay.name}: filter does not match")
                 continue
 
