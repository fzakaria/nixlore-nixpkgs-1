From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] nixos-rebuild-ng: move models.Ssh to process.Remote
Date: Mon, 25 Nov 2024 20:09:56 +0000
Message-ID: <359097.patch.866e1786e331@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097/commits/866e1786e331258f75ace1b191509d6bb3a41646
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             |  5 ++--
 .../src/nixos_rebuild/models.py               | 29 ++----------------
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  8 ++---
 .../src/nixos_rebuild/process.py              | 30 ++++++++++++++++---
 .../nixos-rebuild-ng/src/tests/test_models.py | 12 ++++----
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py |  6 ++--
 .../src/tests/test_process.py                 |  6 ++--
 7 files changed, 48 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index beec4ee33303..f318f5bc918a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -7,7 +7,7 @@ from subprocess import run
 from tempfile import TemporaryDirectory
 from typing import assert_never
 
-from .models import Action, Flake, NRError, Profile, Ssh
+from .models import Action, Flake, NRError, Profile
 from .nix import (
     copy_closure,
     edit,
@@ -22,6 +22,7 @@ from .nix import (
     switch_to_configuration,
     upgrade_channels,
 )
+from .process import Remote
 from .utils import flags_to_dict, info
 
 VERBOSE = 0
@@ -177,7 +178,7 @@ def execute(argv: list[str]) -> None:
     tmpdir_path = Path(tmpdir.name)
 
     profile = Profile.from_name(args.profile_name)
-    target_host = Ssh.from_arg(args.target_host, not args.no_ssh_tty, tmpdir_path)
+    target_host = Remote.from_arg(args.target_host, not args.no_ssh_tty, tmpdir_path)
     flake = Flake.from_arg(args.flake, target_host)
 
     if args.upgrade or args.upgrade_all:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 88e2c3fad7af..21c06ef6b117 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -1,6 +1,5 @@
 from __future__ import annotations
 
-import os
 import platform
 import re
 import subprocess
@@ -9,6 +8,8 @@ from enum import Enum
 from pathlib import Path
 from typing import Any, Callable, ClassVar, Self, TypedDict, override
 
+from .process import Remote, run_wrapper
+
 
 class NRError(Exception):
     "nixos-rebuild general error."
@@ -67,11 +68,9 @@ class Flake:
         return cls(Path(m.group("path")), nixos_attr)
 
     @classmethod
-    def from_arg(cls, flake_arg: Any, target_host: Ssh | None) -> Self | None:
+    def from_arg(cls, flake_arg: Any, target_host: Remote | None) -> Self | None:
         def get_hostname() -> str | None:
             if target_host:
-                from .process import run_wrapper  # circumvent circular import
-
                 try:
                     return run_wrapper(
                         ["uname", "-n"],
@@ -136,25 +135,3 @@ class Profile:
                 path = Path("/nix/var/nix/profiles/system-profiles") / name
                 path.parent.mkdir(mode=0o755, parents=True, exist_ok=True)
                 return cls(name, path)
-
-
-@dataclass(frozen=True)
-class Ssh:
-    host: str
-    opts: list[str]
-    tty: bool
-
-    @classmethod
-    def from_arg(cls, host: str | None, tty: bool | None, tmp_dir: Path) -> Self | None:
-        if host:
-            opts = os.getenv("NIX_SSHOPTS", "").split() + [
-                "-o",
-                "ControlMaster=auto",
-                "-o",
-                f"ControlPath={tmp_dir / "ssh-%n"}",
-                "-o",
-                "ControlPersist=60",
-            ]
-            return cls(host, opts, bool(tty))
-        else:
-            return None
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index ae12cc172e3a..edc1628145da 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -12,7 +12,7 @@ from .models import (
     GenerationJson,
     NRError,
     Profile,
-    Ssh,
+    Remote,
 )
 from .process import run_wrapper
 from .utils import Args, dict_to_flags, info
@@ -22,7 +22,7 @@ FLAKE_FLAGS: Final = ["--extra-experimental-features", "nix-command flakes"]
 
 def copy_closure(
     closure: Path,
-    target_host: Ssh | None,
+    target_host: Remote | None,
     **copy_flags: Args,
 ) -> None:
     host = target_host
@@ -303,7 +303,7 @@ def rollback_temporary_profile(profile: Profile) -> Path | None:
 def set_profile(
     profile: Profile,
     path_to_config: Path,
-    target_host: Ssh | None,
+    target_host: Remote | None,
     sudo: bool,
 ) -> None:
     "Set a path as the current active Nix profile."
@@ -318,7 +318,7 @@ def set_profile(
 def switch_to_configuration(
     path_to_config: Path,
     action: Action,
-    target_host: Ssh | None,
+    target_host: Remote | None,
     sudo: bool,
     install_bootloader: bool = False,
     specialisation: str | None = None,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 1bdc7d95e36f..22436cc621f5 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -2,9 +2,9 @@ from __future__ import annotations
 
 import os
 import subprocess
-from typing import Sequence, TypedDict, Unpack
-
-from .models import Ssh
+from dataclasses import dataclass
+from pathlib import Path
+from typing import Self, Sequence, TypedDict, Unpack
 
 
 # Not exhaustive, but we can always extend it later.
@@ -16,6 +16,28 @@ class RunKwargs(TypedDict, total=False):
     stdout: int | None
 
 
+@dataclass(frozen=True)
+class Remote:
+    host: str
+    opts: list[str]
+    tty: bool
+
+    @classmethod
+    def from_arg(cls, host: str | None, tty: bool | None, tmp_dir: Path) -> Self | None:
+        if host:
+            opts = os.getenv("NIX_SSHOPTS", "").split() + [
+                "-o",
+                "ControlMaster=auto",
+                "-o",
+                f"ControlPath={tmp_dir / "ssh-%n"}",
+                "-o",
+                "ControlPersist=60",
+            ]
+            return cls(host, opts, bool(tty))
+        else:
+            return None
+
+
 def run_wrapper(
     args: Sequence[str | bytes | os.PathLike[str] | os.PathLike[bytes]],
     *,
@@ -23,7 +45,7 @@ def run_wrapper(
     env: dict[str, str] | None = None,  # replaces the current environment
     extra_env: dict[str, str] | None = None,  # appends to the current environment
     allow_tty: bool = True,
-    remote: Ssh | None = None,
+    remote: Remote | None = None,
     sudo: bool = False,
     **kwargs: Unpack[RunKwargs],
 ) -> subprocess.CompletedProcess[str]:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index b11404baa000..04e56522cd46 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -94,9 +94,9 @@ def test_flake_from_arg(mock_node: Any) -> None:
             return_value=subprocess.CompletedProcess([], 0, "remote-hostname\n"),
         ),
     ):
-        assert m.Flake.from_arg("/path/to", m.Ssh("user@host", [], False)) == m.Flake(
-            Path("/path/to"), "nixosConfigurations.remote-hostname"
-        )
+        assert m.Flake.from_arg(
+            "/path/to", m.Remote("user@host", [], False)
+        ) == m.Flake(Path("/path/to"), "nixosConfigurations.remote-hostname")
 
 
 @patch(get_qualified_name(m.Path.mkdir, m), autospec=True)
@@ -113,9 +113,9 @@ def test_profile_from_name(mock_mkdir: Any) -> None:
     mock_mkdir.assert_called_once()
 
 
-def test_ssh_from_name(monkeypatch: Any, tmpdir: Path) -> None:
+def test_remote_from_name(monkeypatch: Any, tmpdir: Path) -> None:
     monkeypatch.setenv("NIX_SSHOPTS", "")
-    assert m.Ssh.from_arg("user@localhost", None, tmpdir) == m.Ssh(
+    assert m.Remote.from_arg("user@localhost", None, tmpdir) == m.Remote(
         "user@localhost",
         [
             "-o",
@@ -129,7 +129,7 @@ def test_ssh_from_name(monkeypatch: Any, tmpdir: Path) -> None:
     )
 
     monkeypatch.setenv("NIX_SSHOPTS", "-f foo -b bar")
-    assert m.Ssh.from_arg("user@localhost", True, tmpdir) == m.Ssh(
+    assert m.Remote.from_arg("user@localhost", True, tmpdir) == m.Remote(
         "user@localhost",
         [
             "-f",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 975294889e4f..23c2567057da 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -18,7 +18,7 @@ def test_copy_closure(mock_run: Any) -> None:
     n.copy_closure(closure, None)
     mock_run.assert_not_called()
 
-    target_host = m.Ssh("user@host", ["--ssh", "opt"], False)
+    target_host = m.Remote("user@host", ["--ssh", "opt"], False)
     n.copy_closure(closure, target_host)
     mock_run.assert_called_with(
         ["nix-copy-closure", "--to", "user@host", closure],
@@ -366,7 +366,7 @@ def test_switch_to_configuration(mock_run: Any, monkeypatch: Any) -> None:
             Path("/path/to/config"),
             m.Action.TEST,
             sudo=True,
-            target_host=m.Ssh("user@localhost", [], False),
+            target_host=m.Remote("user@localhost", [], False),
             install_bootloader=True,
             specialisation="special",
         )
@@ -378,7 +378,7 @@ def test_switch_to_configuration(mock_run: Any, monkeypatch: Any) -> None:
         extra_env={"NIXOS_INSTALL_BOOTLOADER": "1"},
         check=True,
         sudo=True,
-        remote=m.Ssh("user@localhost", [], False),
+        remote=m.Remote("user@localhost", [], False),
     )
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index ae1de83e1780..fc9b5d8e634c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -41,7 +41,7 @@ def test_run(mock_run: Any) -> None:
     p.run_wrapper(
         ["test", "--with", "flags"],
         check=True,
-        remote=m.Ssh("user@localhost", ["--ssh", "opt"], False),
+        remote=m.Remote("user@localhost", ["--ssh", "opt"], False),
     )
     mock_run.assert_called_with(
         ["ssh", "--ssh", "opt", "user@localhost", "--", "test", "--with", "flags"],
@@ -69,7 +69,7 @@ def test_run(mock_run: Any) -> None:
         check=True,
         sudo=True,
         extra_env={"FOO": "bar"},
-        remote=m.Ssh("user@localhost", ["--ssh", "opt"], True),
+        remote=m.Remote("user@localhost", ["--ssh", "opt"], True),
     )
     mock_run.assert_called_with(
         [
@@ -97,5 +97,5 @@ def test_run(mock_run: Any) -> None:
             ["test", "--with", "flags"],
             check=False,
             env={"foo": "bar"},
-            remote=m.Ssh("user@localhost", [], False),
+            remote=m.Remote("user@localhost", [], False),
         )
