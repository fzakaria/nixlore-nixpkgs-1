From: "dhdhxji" <keysindie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deviceTree: Allow applying dtoverlays for DT with no compatible string
Date: Sat, 12 Oct 2024 13:41:06 +0000
Message-ID: <348094.patch.6bc204847455@nixpkgs.nixlore.dev>
In-Reply-To: <348094@nixpkgs.nixlore.dev>
References: <348094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348094/commits/6bc2048474553542e957635c66ef92e7f1293d2f
X-GitHub-Login: dhdhxji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases vendor provided .dts's do not have a `compatible` string set
[example](https://github.com/raspberrypi/linux/blob/rpi-6.1.y/arch/arm/boot/dts/overlays/hat_map.dts).

Trying to patch them with `apply_overlays.py` results in an exception (and
therefore build error) even when the filter didn't match this .dtb.

These changes allow patching .dtbs with no `compatible` set, assuming they
are compatible with the overlay.
---
 .../linux/device-tree/apply_overlays.py        | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/device-tree/apply_overlays.py b/pkgs/os-specific/linux/device-tree/apply_overlays.py
index 307c00fa7863..1fd0ba16cdf9 100644
--- a/pkgs/os-specific/linux/device-tree/apply_overlays.py
+++ b/pkgs/os-specific/linux/device-tree/apply_overlays.py
@@ -4,7 +4,7 @@ from functools import cached_property
 import json
 from pathlib import Path
 
-from libfdt import Fdt, FdtException, FDT_ERR_NOSPACE, fdt_overlay_apply
+from libfdt import Fdt, FdtException, FDT_ERR_NOSPACE, FDT_ERR_NOTFOUND, fdt_overlay_apply
 
 
 @dataclass
@@ -25,7 +25,14 @@ class Overlay:
 
 def get_compatible(fdt):
     root_offset = fdt.path_offset("/")
-    return set(fdt.getprop(root_offset, "compatible").as_stringlist())
+
+    try:
+        return set(fdt.getprop(root_offset, "compatible").as_stringlist())
+    except FdtException as e:
+        if e.err == -FDT_ERR_NOTFOUND:
+            return set()
+        else:
+            raise e
 
 
 def apply_overlay(dt: Fdt, dto: Fdt) -> Fdt:
@@ -77,14 +84,15 @@ def main():
         with source_dt.open("rb") as fd:
             dt = Fdt(fd.read())
 
-        dt_compatible = get_compatible(dt)
-
         for overlay in overlays_data:
             if overlay.filter and overlay.filter not in str(rel_path):
                 print(f"  Skipping overlay {overlay.name}: filter does not match")
                 continue
 
-            if not overlay.compatible.intersection(dt_compatible):
+            dt_compatible = get_compatible(dt)
+            if len(dt_compatible) == 0:
+                print(f"  Device tree {rel_path} has no compatible string set. Assuming it's compatible with overlay")
+            elif not overlay.compatible.intersection(dt_compatible):
                 print(f"  Skipping overlay {overlay.name}: {overlay.compatible} is incompatible with {dt_compatible}")
                 continue
 
