From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-rebuild-ng: do not use get_qualified_name for non-internal modules
Date: Wed, 21 May 2025 16:08:59 +0000
Message-ID: <409472.patch.231feee62ec5@nixpkgs.nixlore.dev>
In-Reply-To: <409472@nixpkgs.nixlore.dev>
References: <409472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409472/commits/231feee62ec58c3411962a46d6461823624a441a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid breakage in future this avoid using `get_qualified_name()` for
any non-internal mock. This is fine because the idea to
`get_qualified_name()` is to make it easier to refactor since you can
rename the method name and this is also automatically rename the mocks,
but non-internal mocks are unlikely to change names anyway.

(cherry picked from commit 90f7121314791a8907f58bef465245a9a9a7e23b)
---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  6 +-
 .../src/nixos_rebuild/process.py              |  4 +-
 .../nixos-rebuild-ng/src/tests/test_main.py   | 55 ++++++++++---------
 .../nixos-rebuild-ng/src/tests/test_models.py |  7 +--
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py |  2 +-
 .../src/tests/test_process.py                 | 10 +---
 6 files changed, 40 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 0929cf7fe4aa..f4f3db5f13b5 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -2,6 +2,7 @@ import json
 import logging
 import os
 import textwrap
+import uuid
 from concurrent.futures import ThreadPoolExecutor
 from datetime import datetime
 from importlib.resources import files
@@ -9,7 +10,6 @@ from pathlib import Path
 from string import Template
 from subprocess import PIPE, CalledProcessError
 from typing import Final, Literal
-from uuid import uuid4
 
 from . import tmpdir
 from .constants import WITH_NIX_2_18
@@ -107,7 +107,7 @@ def build_remote(
             "--attr",
             build_attr.to_attr(attr),
             "--add-root",
-            tmpdir.TMPDIR_PATH / uuid4().hex,
+            tmpdir.TMPDIR_PATH / uuid.uuid4().hex,
             *dict_to_flags(instantiate_flags),
         ],
         stdout=PIPE,
@@ -127,7 +127,7 @@ def build_remote(
                 "--realise",
                 drv,
                 "--add-root",
-                remote_tmpdir / uuid4().hex,
+                remote_tmpdir / uuid.uuid4().hex,
                 *dict_to_flags(realise_flags),
             ],
             remote=build_host,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 0c556411331e..462c4178e8f7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -1,4 +1,5 @@
 import atexit
+import getpass
 import logging
 import os
 import re
@@ -6,7 +7,6 @@ import shlex
 import subprocess
 from collections.abc import Sequence
 from dataclasses import dataclass
-from getpass import getpass
 from typing import Final, Self, TypedDict, Unpack
 
 from . import tmpdir
@@ -46,7 +46,7 @@ class Remote:
             cls._validate_opts(opts, ask_sudo_password)
         sudo_password = None
         if ask_sudo_password:
-            sudo_password = getpass(f"[sudo] password for {host}: ")
+            sudo_password = getpass.getpass(f"[sudo] password for {host}: ")
         return cls(host, opts, sudo_password)
 
     @staticmethod
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index f218311cf63d..e41bd1c6ad0f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -1,4 +1,5 @@
 import logging
+import os
 import textwrap
 import uuid
 from pathlib import Path
@@ -126,8 +127,8 @@ def test_parse_args() -> None:
     ]
 
 
-@patch.dict(nr.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.os.execve, nr.os), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("os.execve", autospec=True)
 @patch(get_qualified_name(nr.nix.build), autospec=True)
 def test_reexec(mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch) -> None:
     monkeypatch.setattr(nr, "EXECUTABLE", "nixos-rebuild-ng")
@@ -170,8 +171,8 @@ def test_reexec(mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch) -
     )
 
 
-@patch.dict(nr.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.os.execve, nr.os), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("os.execve", autospec=True)
 @patch(get_qualified_name(nr.nix.build_flake), autospec=True)
 def test_reexec_flake(
     mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch
@@ -212,8 +213,8 @@ def test_reexec_flake(
     )
 
 
-@patch.dict(nr.process.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
 def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
     nixpkgs_path.mkdir()
@@ -296,8 +297,8 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
-@patch.dict(nr.process.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
 def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
@@ -345,8 +346,8 @@ def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
-@patch.dict(nr.process.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
 def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
@@ -420,8 +421,8 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
-@patch.dict(nr.process.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
 def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
@@ -503,13 +504,13 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
-@patch.dict(nr.process.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
-@patch(get_qualified_name(nr.cleanup_ssh, nr), autospec=True)
-@patch(get_qualified_name(nr.nix.uuid4, nr.nix), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
+@patch("uuid.uuid4", autospec=True)
+@patch(get_qualified_name(nr.cleanup_ssh), autospec=True)
 def test_execute_nix_switch_build_target_host(
-    mock_uuid4: Mock,
     mock_cleanup_ssh: Mock,
+    mock_uuid4: Mock,
     mock_run: Mock,
     tmp_path: Path,
 ) -> None:
@@ -713,9 +714,9 @@ def test_execute_nix_switch_build_target_host(
     )
 
 
-@patch.dict(nr.process.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
-@patch(get_qualified_name(nr.cleanup_ssh, nr), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
+@patch(get_qualified_name(nr.cleanup_ssh), autospec=True)
 def test_execute_nix_switch_flake_target_host(
     mock_cleanup_ssh: Mock,
     mock_run: Mock,
@@ -816,9 +817,9 @@ def test_execute_nix_switch_flake_target_host(
     )
 
 
-@patch.dict(nr.process.os.environ, {}, clear=True)
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
-@patch(get_qualified_name(nr.cleanup_ssh, nr), autospec=True)
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
+@patch(get_qualified_name(nr.cleanup_ssh), autospec=True)
 def test_execute_nix_switch_flake_build_host(
     mock_cleanup_ssh: Mock,
     mock_run: Mock,
@@ -927,7 +928,7 @@ def test_execute_nix_switch_flake_build_host(
     )
 
 
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch("subprocess.run", autospec=True)
 def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
     nixpkgs_path.touch()
@@ -1004,7 +1005,7 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch("subprocess.run", autospec=True)
 def test_execute_build(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
@@ -1033,7 +1034,7 @@ def test_execute_build(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch("subprocess.run", autospec=True)
 def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
@@ -1082,7 +1083,7 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
-@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch("subprocess.run", autospec=True)
 @patch("pathlib.Path.exists", autospec=True, return_value=True)
 @patch("pathlib.Path.mkdir", autospec=True)
 def test_execute_test_rollback(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index 0bbe42d3291b..cf9c052c709b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -1,4 +1,3 @@
-import platform
 import subprocess
 from pathlib import Path
 from unittest.mock import Mock, patch
@@ -77,7 +76,7 @@ def test_flake_to_attr() -> None:
     )
 
 
-@patch(get_qualified_name(platform.node), autospec=True)
+@patch("platform.node", autospec=True)
 def test_flake_from_arg(
     mock_node: Mock, monkeypatch: MonkeyPatch, tmpdir: Path
 ) -> None:
@@ -119,7 +118,7 @@ def test_flake_from_arg(
             return_value=False,
         ),
         patch(
-            get_qualified_name(m.discover_git, m),
+            get_qualified_name(m.discover_git),
             autospec=True,
             return_value="/etc/nixos",
         ),
@@ -151,7 +150,7 @@ def test_flake_from_arg(
 
     with (
         patch(
-            get_qualified_name(m.subprocess.run),
+            "subprocess.run",
             autospec=True,
             return_value=subprocess.CompletedProcess([], 0, "remote-hostname\n"),
         ),
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 9a30c0dce011..2180abd55d71 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -78,7 +78,7 @@ def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) ->
 
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
-@patch(get_qualified_name(n.uuid4, n), autospec=True)
+@patch("uuid.uuid4", autospec=True)
 def test_build_remote(
     mock_uuid4: Mock, mock_run: Mock, monkeypatch: MonkeyPatch
 ) -> None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index 8ac92bb4848b..84eba633b21b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -6,10 +6,8 @@ from pytest import MonkeyPatch
 import nixos_rebuild.models as m
 import nixos_rebuild.process as p
 
-from .helpers import get_qualified_name
 
-
-@patch(get_qualified_name(p.subprocess.run), autospec=True)
+@patch("subprocess.run", autospec=True)
 def test_run(mock_run: Any) -> None:
     p.run_wrapper(["test", "--with", "flags"], check=True)
     mock_run.assert_called_with(
@@ -96,7 +94,7 @@ def test_run(mock_run: Any) -> None:
     )
 
 
-@patch(get_qualified_name(p.subprocess.run), autospec=True)
+@patch("subprocess.run", autospec=True)
 def test__kill_long_running_ssh_process(mock_run: Any) -> None:
     p._kill_long_running_ssh_process(
         [
@@ -135,9 +133,7 @@ def test_remote_from_name(monkeypatch: MonkeyPatch) -> None:
         sudo_password=None,
     )
 
-    # get_qualified_name doesn't work because getpass is aliased to another
-    # function
-    with patch(f"{p.__name__}.getpass", autospec=True, return_value="password"):
+    with patch("getpass.getpass", autospec=True, return_value="password"):
         monkeypatch.setenv("NIX_SSHOPTS", "-f foo -b bar -t")
         assert m.Remote.from_arg("user@localhost", True, True) == m.Remote(
             "user@localhost",
