From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/41] nixos-rebuild-ng: do not fail if re-exec fails
Date: Fri, 29 Nov 2024 20:14:12 +0000
Message-ID: <360215.patch.cfe42fba1c5c@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/cfe42fba1c5c0f8dde09946d122ee02f4d67f997
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             | 43 +++++++++++--------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index e7124f93001b..d51a3c273c33 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -5,7 +5,7 @@ import logging
 import os
 import sys
 from pathlib import Path
-from subprocess import run
+from subprocess import CalledProcessError, run
 from typing import assert_never
 
 from . import nix
@@ -185,27 +185,32 @@ def execute(argv: list[str]) -> None:
     # untrusted tree.
     can_run = action in (Action.SWITCH, Action.BOOT, Action.TEST)
 
+    if args.upgrade or args.upgrade_all:
+        nix.upgrade_channels(bool(args.upgrade_all))
+
     # Re-exec to a newer version of the script before building to ensure we get
     # the latest fixes
     if can_run and not args.fast and not os.environ.get("_NIXOS_REBUILD_REEXEC"):
-        if flake:
-            drv = nix.build_flake("pkgs.nixos-rebuild-ng", flake, **flake_build_flags)
-        else:
-            drv = nix.build("pkgs.nixos-rebuild-ng", build_attr, **build_flags)
-        new = drv / "bin/nixos-rebuild-ng"
-        current = Path(argv[0])
-        # Disable re-exec during development
-        if current.name != "__main__.py" and new != current:
-            logging.debug(
-                "detected newer version of script, re-exec'ing, current=%s, new=%s",
-                argv[0],
-                new,
-            )
-            cleanup_ssh()
-            os.execve(new, argv, os.environ | {"_NIXOS_REBUILD_REEXEC": "1"})
-
-    if args.upgrade or args.upgrade_all:
-        nix.upgrade_channels(bool(args.upgrade_all))
+        try:
+            if flake:
+                drv = nix.build_flake(
+                    "pkgs.nixos-rebuild-ng", flake, **flake_build_flags
+                )
+            else:
+                drv = nix.build("pkgs.nixos-rebuild-ng", build_attr, **build_flags)
+            new = drv / "bin/nixos-rebuild-ng"
+            current = Path(argv[0])
+            # Disable re-exec during development
+            if current.name != "__main__.py" and new != current:
+                logging.debug(
+                    "detected newer version of script, re-exec'ing, current=%s, new=%s",
+                    argv[0],
+                    new,
+                )
+                cleanup_ssh()
+                os.execve(new, argv, os.environ | {"_NIXOS_REBUILD_REEXEC": "1"})
+        except CalledProcessError:
+            logger.warning("could not find a newer version of nixos-rebuild")
 
     if can_run and not flake:
         nixpkgs_path = nix.find_file("nixpkgs", **build_flags)
