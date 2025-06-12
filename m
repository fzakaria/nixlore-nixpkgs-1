From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] limine-install: added some types, moved some global declarations to the top
Date: Thu, 12 Jun 2025 16:20:36 +0000
Message-ID: <416188.patch.a400295ad2e5@nixpkgs.nixlore.dev>
In-Reply-To: <416188@nixpkgs.nixlore.dev>
References: <416188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416188/commits/a400295ad2e5a900524b171b90ae91a09f572fe3
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 .../boot/loader/limine/limine-install.py      | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 384584f05db0..1d04b588c061 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -6,7 +6,7 @@ from typing import Any, Callable, Dict, List, Optional, Tuple
 import datetime
 import hashlib
 import json
-import ctypes
+from ctypes import CDLL
 import os
 import psutil
 import re
@@ -17,11 +17,25 @@ import tempfile
 import textwrap
 
 
-limine_dir = None
-can_use_direct_paths = False
+@dataclass
+class BootSpec:
+    system: str
+    init: str
+    kernel: str
+    kernelParams: List[str]
+    label: str
+    toplevel: str
+    specialisations: Dict[str, "BootSpec"]
+    initrd: str | None = None
+    initrdSecrets: str | None = None
+
+
 install_config = json.load(open('@configPath@', 'r'))
-libc = ctypes.CDLL("libc.so.6")
+libc = CDLL("libc.so.6")
 
+limine_dir: Optional[str] = None
+can_use_direct_paths = False
+paths: Dict[str, bool] = {}
 
 def config(*path: List[str]) -> Optional[Any]:
     result = install_config
@@ -76,8 +90,6 @@ def is_encrypted(device: str) -> bool:
 def is_fs_type_supported(fs_type: str) -> bool:
     return fs_type.startswith('vfat')
 
-paths = {}
-
 def get_copied_path_uri(path: str, target: str) -> str:
     result = ''
 
@@ -117,20 +129,6 @@ def get_file_uri(profile: str, gen: Optional[str], spec: Optional[str], name: st
 def get_kernel_uri(kernel_path: str) -> str:
     return get_copied_path_uri(kernel_path, "kernels")
 
-
-@dataclass
-class BootSpec:
-    system: str
-    init: str
-    kernel: str
-    kernelParams: List[str]
-    label: str
-    toplevel: str
-    specialisations: Dict[str, "BootSpec"]
-    initrd: str | None = None
-    initrdSecrets: str | None = None
-
-
 def bootjson_to_bootspec(bootjson: dict) -> BootSpec:
     specialisations = bootjson['org.nixos.specialisation.v1']
     specialisations = {k: bootjson_to_bootspec(v) for k, v in specialisations.items()}
