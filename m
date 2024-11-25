From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] nixos-rebuild-ng: create instance for dataclass from Self
Date: Mon, 25 Nov 2024 20:09:47 +0000
Message-ID: <359097.patch.e47b17e239c6@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097/commits/e47b17e239c6f09ea20437ba8f3f32acfee1af17
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             |  2 --
 .../src/nixos_rebuild/models.py               | 24 +++++++++----------
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  2 --
 .../src/nixos_rebuild/process.py              |  2 --
 .../src/nixos_rebuild/utils.py                |  2 --
 .../ni/nixos-rebuild-ng/src/pyproject.toml    |  2 --
 6 files changed, 11 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index fcb615eefa6e..07158b22e0e1 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -1,5 +1,3 @@
-from __future__ import annotations
-
 import argparse
 import json
 import os
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 7d9082824ed8..d88faffaf019 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -1,12 +1,10 @@
-from __future__ import annotations
-
 import os
 import platform
 import re
 from dataclasses import dataclass
 from enum import Enum
 from pathlib import Path
-from typing import Any, ClassVar, TypedDict, override
+from typing import Any, ClassVar, Self, TypedDict, override
 
 
 class NRError(Exception):
@@ -54,15 +52,15 @@ class Flake:
         return f"{self.path}#{self.attr}"
 
     @classmethod
-    def parse(cls, flake_str: str, hostname: str | None = None) -> Flake:
+    def parse(cls, flake_str: str, hostname: str | None = None) -> Self:
         m = cls._re.match(flake_str)
         assert m is not None, f"got no matches for {flake_str}"
         attr = m.group("attr")
         nixos_attr = f"nixosConfigurations.{attr or hostname or "default"}"
-        return Flake(Path(m.group("path")), nixos_attr)
+        return cls(Path(m.group("path")), nixos_attr)
 
     @classmethod
-    def from_arg(cls, flake_arg: Any) -> Flake | None:
+    def from_arg(cls, flake_arg: Any) -> Self | None:
         hostname = platform.node()
         match flake_arg:
             case str(s):
@@ -106,15 +104,15 @@ class Profile:
     name: str
     path: Path
 
-    @staticmethod
-    def from_name(name: str = "system") -> Profile:
+    @classmethod
+    def from_name(cls, name: str = "system") -> Self:
         match name:
             case "system":
-                return Profile(name, Path("/nix/var/nix/profiles/system"))
+                return cls(name, Path("/nix/var/nix/profiles/system"))
             case _:
                 path = Path("/nix/var/nix/profiles/system-profiles") / name
                 path.parent.mkdir(mode=0o755, parents=True, exist_ok=True)
-                return Profile(name, path)
+                return cls(name, path)
 
 
 @dataclass(frozen=True)
@@ -122,10 +120,10 @@ class SSH:
     host: str
     opts: list[str]
 
-    @staticmethod
-    def from_arg(host: str | None) -> SSH | None:
+    @classmethod
+    def from_arg(cls, host: str | None) -> Self | None:
         if host:
             opts = os.getenv("SSH_OPTS", "").split()
-            return SSH(host, opts)
+            return cls(host, opts)
         else:
             return None
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index bedd6a265879..3f1f81cb6257 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -1,5 +1,3 @@
-from __future__ import annotations
-
 import os
 import shutil
 from datetime import datetime
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 95a962904d68..123acf3e60e6 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -1,5 +1,3 @@
-from __future__ import annotations
-
 import os
 import subprocess
 from typing import Any, Sequence
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
index 704688a3a3c7..6c96358441e1 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
@@ -1,5 +1,3 @@
-from __future__ import annotations
-
 import argparse
 import sys
 from functools import partial
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
index 457bcfe011b6..e70719c1c4fe 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
@@ -38,8 +38,6 @@ ignore_missing_imports = true
 extend-select = [
     # ensure imports are sorted
     "I",
-    # require 'from __future__ import annotations'
-    "FA102",
     # require `check` argument for `subprocess.run`
     "PLW1510",
 ]
