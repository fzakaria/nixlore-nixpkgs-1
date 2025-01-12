From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos-rebuild-ng: use nixpkgs.source over <nixpkgs> if set
Date: Sun, 12 Jan 2025 14:30:32 +0000
Message-ID: <373201.patch.9ecb30b097d2@nixpkgs.nixlore.dev>
In-Reply-To: <373201@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201/commits/9ecb30b097d294716fae31f28708e5d610e621b0
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/models.py               | 27 ++++++-
 .../nixos-rebuild-ng/src/tests/test_main.py   | 74 ++++++++++++++-----
 .../nixos-rebuild-ng/src/tests/test_models.py | 17 ++++-
 3 files changed, 98 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index c79052f3752f..c69c999e355d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -1,6 +1,8 @@
 import platform
 import re
+import os
 import subprocess
+import textwrap
 from dataclasses import dataclass
 from enum import Enum
 from pathlib import Path
@@ -57,7 +59,30 @@ class BuildAttr:
     @classmethod
     def from_arg(cls, attr: str | None, file: str | None) -> Self:
         if not (attr or file):
-            return cls("<nixpkgs/nixos>", None)
+            # If present, use config.nixpkgs.source
+            nixos_config = os.getenv("NIXOS_CONFIG", "<nixos-config>")
+            r = run_wrapper(
+                [
+                    "nix-instantiate",
+                    "--eval",
+                    "--expr",
+                    textwrap.dedent(f"""
+                      (import <nixpkgs/nixos> {{
+                        configuration = {{
+                          imports = [ {nixos_config} ];
+                          _module.check = false;
+                        }};
+                      }}).config.nixpkgs.source
+                    """),
+                ],
+                check=False,
+                capture_output=True,
+            )
+            if r.returncode == 0:
+                return cls(r.stdout.strip('"\n') + "/nixos", None)
+            else:
+                # Fall back to nixpkgs channel
+                return cls("<nixpkgs/nixos>", None)
         return cls(Path(file or "default.nix"), attr)
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index ba67fa838578..a7fe7213aa3e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -140,19 +140,37 @@ def test_execute_nix_boot(mock_run: Any, tmp_path: Path) -> None:
         elif args[0] == "nix-build":
             return CompletedProcess([], 0, str(config_path))
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, "")
 
     mock_run.side_effect = run_side_effect
 
     nr.execute(["nixos-rebuild", "boot", "--no-flake", "-vvv", "--fast"])
 
-    assert mock_run.call_count == 6
+    assert mock_run.call_count == 7
     mock_run.assert_has_calls(
         [
+            call(
+                [
+                    "nix-instantiate",
+                    "--eval",
+                    "--expr",
+                    textwrap.dedent("""
+                      (import <nixpkgs/nixos> {
+                        configuration = {
+                          imports = [ <nixos-config> ];
+                          _module.check = false;
+                        };
+                      }).config.nixpkgs.source
+                    """)
+                ],
+                check=False,
+                capture_output=True,
+                **DEFAULT_RUN_KWARGS
+            ),
             call(
                 ["nix-instantiate", "--find-file", "nixpkgs", "-vvv"],
-                stdout=PIPE,
                 check=False,
+                stdout=PIPE,
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
@@ -169,7 +187,7 @@ def test_execute_nix_boot(mock_run: Any, tmp_path: Path) -> None:
             call(
                 [
                     "nix-build",
-                    "<nixpkgs/nixos>",
+                    str(nixpkgs_path / "nixos"),
                     "--attr",
                     "config.system.build.toplevel",
                     "-vvv",
@@ -269,7 +287,7 @@ def test_execute_nix_build_image_flake(mock_run: Any, tmp_path: Path) -> None:
         elif args[0] == "nix":
             return CompletedProcess([], 0, str(config_path))
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, "")
 
     mock_run.side_effect = run_side_effect
 
@@ -284,7 +302,7 @@ def test_execute_nix_build_image_flake(mock_run: Any, tmp_path: Path) -> None:
         ]
     )
 
-    assert mock_run.call_count == 2
+    assert mock_run.call_count == 3
     mock_run.assert_has_calls(
         [
             call(
@@ -327,7 +345,7 @@ def test_execute_nix_switch_flake(mock_run: Any, tmp_path: Path) -> None:
         if args[0] == "nix":
             return CompletedProcess([], 0, str(config_path))
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, "")
 
     mock_run.side_effect = run_side_effect
 
@@ -348,7 +366,7 @@ def test_execute_nix_switch_flake(mock_run: Any, tmp_path: Path) -> None:
         ]
     )
 
-    assert mock_run.call_count == 3
+    assert mock_run.call_count == 4
     mock_run.assert_has_calls(
         [
             call(
@@ -405,7 +423,7 @@ def test_execute_nix_switch_flake_target_host(
         if args[0] == "nix":
             return CompletedProcess([], 0, str(config_path))
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, "")
 
     mock_run.side_effect = run_side_effect
 
@@ -422,7 +440,7 @@ def test_execute_nix_switch_flake_target_host(
         ]
     )
 
-    assert mock_run.call_count == 4
+    assert mock_run.call_count == 5
     mock_run.assert_has_calls(
         [
             call(
@@ -496,7 +514,7 @@ def test_execute_nix_switch_flake_build_host(
         if args[0] == "ssh" and "nix" in args:
             return CompletedProcess([], 0, str(config_path))
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, "")
 
     mock_run.side_effect = run_side_effect
 
@@ -512,7 +530,7 @@ def test_execute_nix_switch_flake_build_host(
         ]
     )
 
-    assert mock_run.call_count == 6
+    assert mock_run.call_count == 7
     mock_run.assert_has_calls(
         [
             call(
@@ -621,15 +639,37 @@ def test_execute_build(mock_run: Any, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
     mock_run.side_effect = [
+        # nix-instantiate
+        CompletedProcess([], 1, ""),
         # nixos_build_flake
         CompletedProcess([], 0, str(config_path)),
     ]
 
     nr.execute(["nixos-rebuild", "build", "--no-flake", "--fast"])
 
-    assert mock_run.call_count == 1
+    assert mock_run.call_count == 2
     mock_run.assert_has_calls(
         [
+            call(
+                [
+                    "nix-instantiate",
+                    "--eval",
+                    "--expr",
+                    textwrap.dedent("""
+                      (import <nixpkgs/nixos> {
+                        configuration = {
+                          imports = [ <nixos-config> ];
+                          _module.check = false;
+                        };
+                      }).config.nixpkgs.source
+                    """)
+
+                ],
+                check=False,
+                capture_output=True,
+                **DEFAULT_RUN_KWARGS,
+
+            ),
             call(
                 [
                     "nix-build",
@@ -654,7 +694,7 @@ def test_execute_test_flake(mock_run: Any, tmp_path: Path) -> None:
         if args[0] == "nix":
             return CompletedProcess([], 0, str(config_path))
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, "")
 
     mock_run.side_effect = run_side_effect
 
@@ -662,7 +702,7 @@ def test_execute_test_flake(mock_run: Any, tmp_path: Path) -> None:
         ["nixos-rebuild", "test", "--flake", "github:user/repo#hostname", "--fast"]
     )
 
-    assert mock_run.call_count == 2
+    assert mock_run.call_count == 3
     mock_run.assert_has_calls(
         [
             call(
@@ -707,7 +747,7 @@ def test_execute_test_rollback(
                 """),
             )
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, "")
 
     mock_run.side_effect = run_side_effect
 
@@ -715,7 +755,7 @@ def test_execute_test_rollback(
         ["nixos-rebuild", "test", "--rollback", "--profile-name", "foo", "--fast"]
     )
 
-    assert mock_run.call_count == 2
+    assert mock_run.call_count == 3
     mock_run.assert_has_calls(
         [
             call(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index 20a5b85cf455..5349f4626a5e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -4,13 +4,26 @@ from pathlib import Path
 from typing import Any
 from unittest.mock import patch
 
+import nixos_rebuild as nr
 import nixos_rebuild.models as m
 
 from .helpers import get_qualified_name
 
 
-def test_build_attr_from_arg() -> None:
-    assert m.BuildAttr.from_arg(None, None) == m.BuildAttr("<nixpkgs/nixos>", None)
+def test_build_attr_from_arg(tmp_path: Path) -> None:
+    nixpkgs_path = tmp_path / "nixpkgs"
+    with patch(
+        get_qualified_name(nr.process.subprocess.run),
+        autospec=True,
+        return_value=subprocess.CompletedProcess([], 0, f"\"{nixpkgs_path}\"\n")
+    ):
+        assert m.BuildAttr.from_arg(None, None) == m.BuildAttr(str(nixpkgs_path / "nixos"), None)
+    with patch(
+        get_qualified_name(nr.process.subprocess.run),
+        autospec=True,
+        return_value=subprocess.CompletedProcess([], 1, "")
+    ):
+        assert m.BuildAttr.from_arg(None, None) == m.BuildAttr("<nixpkgs/nixos>", None)
     assert m.BuildAttr.from_arg("attr", None) == m.BuildAttr(
         Path("default.nix"), "attr"
     )
