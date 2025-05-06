From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Tue, 06 May 2025 23:51:19 +0000
Message-ID: <404789.patch.943999f25f45@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789/commits/943999f25f45b90837b2a47f54b0c0dae357eb16
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new flag that will allow to change the strategy on how to do
closure copies between 2 remote hosts. `--transfer-mode=default` and
`--transfer-mode=nix23` were the 2 modes that were already implemented
(and would change depending if Nix 2.18+ was being used or not).

`--transfer-mode=bastion` is a "new" mode. New in quotes because this is
similar to the old mode use in `nixos-rebuild`. This mode SSH'd to the
build host and starts the copy to the target host from the build host,
a common setup in bastion hosts, hence the name. This mode is
technically more efficient than the other 2, since the 2 remote hosts
communicate directly, but it also means it needs additional setup, and
hence it will not be the default.
---
 .../src/nixos_rebuild/__init__.py             | 17 ++++-
 .../src/nixos_rebuild/models.py               | 20 +++++-
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 70 ++++++++++++-------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 44 ++++++++++--
 4 files changed, 116 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 78b961b03e16..7fefb16d9577 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -9,7 +9,15 @@ from typing import Final, assert_never
 
 from . import nix, tmpdir
 from .constants import EXECUTABLE, WITH_NIX_2_18, WITH_REEXEC, WITH_SHELL_FILES
-from .models import Action, BuildAttr, Flake, ImageVariants, NRError, Profile
+from .models import (
+    Action,
+    BuildAttr,
+    Flake,
+    ImageVariants,
+    NRError,
+    Profile,
+    TransferMode,
+)
 from .process import Remote, cleanup_ssh
 from .utils import Args, LogFormatter, tabulate
 
@@ -188,6 +196,12 @@ def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentPa
         help="Selects an image variant to build from the "
         + "config.system.build.images attribute of the given configuration",
     )
+    main_parser.add_argument(
+        "--transfer-mode",
+        help="Transfer mode to be used when both --build-host and --target-host are used",
+        choices=TransferMode.values(),
+        default=TransferMode.DEFAULT if WITH_NIX_2_18 else TransferMode.NIX_2_3,
+    )
     main_parser.add_argument("action", choices=Action.values(), nargs="?")
 
     return main_parser, sub_parsers
@@ -488,6 +502,7 @@ def execute(argv: list[str]) -> None:
                     to_host=target_host,
                     from_host=build_host,
                     copy_flags=copy_flags,
+                    transfer_mode=TransferMode(args.transfer_mode),
                 )
                 if action in (Action.SWITCH, Action.BOOT):
                     nix.set_profile(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 0d67bc81aed9..30c27c81d037 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -41,9 +41,23 @@ class Action(Enum):
     def __str__(self) -> str:
         return self.value
 
-    @staticmethod
-    def values() -> list[str]:
-        return [a.value for a in Action]
+    @classmethod
+    def values(cls) -> list[str]:
+        return [a.value for a in cls]
+
+
+class TransferMode(Enum):
+    DEFAULT = "default"
+    NIX_2_3 = "nix23"
+    BASTION = "bastion"
+
+    @override
+    def __str__(self) -> str:
+        return self.value
+
+    @classmethod
+    def values(cls) -> list[str]:
+        return [a.value for a in cls]
 
 
 @dataclass(frozen=True)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index dc95b914b360..1ba55e3effb9 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -12,7 +12,6 @@ from subprocess import PIPE, CalledProcessError
 from typing import Final, Literal
 
 from . import tmpdir
-from .constants import WITH_NIX_2_18
 from .models import (
     Action,
     BuildAttr,
@@ -23,6 +22,7 @@ from .models import (
     NRError,
     Profile,
     Remote,
+    TransferMode,
 )
 from .process import SSH_DEFAULT_OPTS, run_wrapper
 from .utils import Args, dict_to_flags
@@ -185,29 +185,39 @@ def copy_closure(
     to_host: Remote | None,
     from_host: Remote | None = None,
     copy_flags: Args | None = None,
+    transfer_mode: TransferMode = TransferMode.DEFAULT,
 ) -> None:
     """Copy a nix closure to or from host to localhost.
 
     Also supports copying a closure from a remote to another remote."""
-
     sshopts = os.getenv("NIX_SSHOPTS", "")
-    extra_env = {
-        "NIX_SSHOPTS": " ".join(filter(lambda x: x, [*SSH_DEFAULT_OPTS, sshopts]))
-    }
+    local_sshopts = " ".join(filter(lambda x: x, [*SSH_DEFAULT_OPTS, sshopts]))
+
+    def nix_copy_closure(
+        from_host: Remote | None = None,
+        to_host: Remote | None = None,
+    ) -> None:
+        host = to_host or from_host
+        assert host, "to_host and to_host are both None"
 
-    def nix_copy_closure(host: Remote, to: bool) -> None:
         run_wrapper(
             [
                 "nix-copy-closure",
                 *dict_to_flags(copy_flags),
-                "--to" if to else "--from",
+                "--to" if to_host else "--from",
                 host.host,
                 closure,
             ],
-            extra_env=extra_env,
+            extra_env={
+                # We do not add the SSH_DEFAULT_OPTS in the remote to remote
+                # case, otherwise it will fail because ControlPath will
+                # not exist in remote
+                "NIX_SSHOPTS": sshopts if from_host and to_host else local_sshopts
+            },
+            remote=from_host if to_host else None,
         )
 
-    def nix_copy(to_host: Remote, from_host: Remote) -> None:
+    def nix_copy(from_host: Remote, to_host: Remote) -> None:
         run_wrapper(
             [
                 "nix",
@@ -219,27 +229,33 @@ def copy_closure(
                 f"ssh://{to_host.host}",
                 closure,
             ],
-            extra_env=extra_env,
+            extra_env={"NIX_SSHOPTS": local_sshopts},
         )
 
-    match (to_host, from_host):
-        case (None, None):
+    match (from_host, to_host, transfer_mode):
+        case (None, None, _):
             return
-        case (Remote(_) as host, None) | (None, Remote(_) as host):
-            nix_copy_closure(host, to=bool(to_host))
-        case (Remote(_), Remote(_)):
-            if WITH_NIX_2_18:
-                # With newer Nix, use `nix copy` instead of `nix-copy-closure`
-                # since it supports `--to` and `--from` at the same time
-                # TODO: once we drop Nix 2.3 from nixpkgs, remove support for
-                # `nix-copy-closure`
-                nix_copy(to_host, from_host)
-            else:
-                # With older Nix, we need to copy from to local and local to
-                # host. This means it is slower and need additional disk space
-                # in local
-                nix_copy_closure(from_host, to=False)
-                nix_copy_closure(to_host, to=True)
+        case (Remote(_), None, _):
+            nix_copy_closure(from_host=from_host)
+        case (None, Remote(_), _):
+            nix_copy_closure(to_host=to_host)
+        case (Remote(_), Remote(_), TransferMode.DEFAULT):
+            # With newer Nix, use `nix copy` instead of `nix-copy-closure`
+            # since it supports `--to` and `--from` at the same time
+            # TODO: once we drop Nix 2.3 from nixpkgs, remove support for
+            # `nix-copy-closure`
+            nix_copy(from_host, to_host)
+        case (Remote(_), Remote(_), TransferMode.NIX_2_3):
+            # With older Nix, we need to copy from to local and local to
+            # host. This means it is slower and need additional disk space
+            # in local
+            nix_copy_closure(from_host=from_host)
+            nix_copy_closure(to_host=to_host)
+        case (Remote(_), Remote(_), TransferMode.BASTION):
+            # Bastion mode will connect to build host and copy data from it
+            # to target host. This is generally more efficient, but also need
+            # extra setup (and this is why it is not the default)
+            nix_copy_closure(from_host, to_host)
 
 
 def edit(flake: Flake | None, flake_flags: Args | None = None) -> None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 195f929aaf53..9f6882f46e61 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -160,6 +160,7 @@ def test_build_remote(
                 extra_env={
                     "NIX_SSHOPTS": " ".join([*p.SSH_DEFAULT_OPTS, "--ssh opts"])
                 },
+                remote=None,
             ),
             call(
                 ["mktemp", "-d", "-t", "nixos-rebuild.XXXXX"],
@@ -234,6 +235,7 @@ def test_build_remote_flake(
                 extra_env={
                     "NIX_SSHOPTS": " ".join([*p.SSH_DEFAULT_OPTS, "--ssh opts"])
                 },
+                remote=None,
             ),
             call(
                 [
@@ -265,6 +267,7 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
         mock_run.assert_called_with(
             ["nix-copy-closure", "--to", "user@target.host", closure],
             extra_env={"NIX_SSHOPTS": " ".join(p.SSH_DEFAULT_OPTS)},
+            remote=None,
         )
 
     monkeypatch.setenv("NIX_SSHOPTS", "--ssh build-opt")
@@ -275,15 +278,21 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
             extra_env={
                 "NIX_SSHOPTS": " ".join([*p.SSH_DEFAULT_OPTS, "--ssh build-opt"])
             },
+            remote=None,
         )
 
     monkeypatch.setenv("NIX_SSHOPTS", "--ssh build-target-opt")
-    monkeypatch.setattr(n, "WITH_NIX_2_18", True)
     extra_env = {
         "NIX_SSHOPTS": " ".join([*p.SSH_DEFAULT_OPTS, "--ssh build-target-opt"])
     }
     with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
-        n.copy_closure(closure, target_host, build_host, {"copy_flag": True})
+        n.copy_closure(
+            closure,
+            target_host,
+            build_host,
+            {"copy_flag": True},
+            transfer_mode=m.TransferMode.DEFAULT,
+        )
         mock_run.assert_called_with(
             [
                 "nix",
@@ -298,18 +307,45 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
             extra_env=extra_env,
         )
 
-    monkeypatch.setattr(n, "WITH_NIX_2_18", False)
     with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
-        n.copy_closure(closure, target_host, build_host)
+        n.copy_closure(
+            closure,
+            target_host,
+            build_host,
+            transfer_mode=m.TransferMode.NIX_2_3,
+        )
         mock_run.assert_has_calls(
             [
                 call(
                     ["nix-copy-closure", "--from", "user@build.host", closure],
                     extra_env=extra_env,
+                    remote=None,
                 ),
                 call(
                     ["nix-copy-closure", "--to", "user@target.host", closure],
                     extra_env=extra_env,
+                    remote=None,
+                ),
+            ]
+        )
+
+    with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
+        n.copy_closure(
+            closure,
+            target_host,
+            build_host,
+            transfer_mode=m.TransferMode.BASTION,
+        )
+        mock_run.assert_has_calls(
+            [
+                call(
+                    ["nix-copy-closure", "--to", "user@target.host", closure],
+                    extra_env={"NIX_SSHOPTS": "--ssh build-target-opt"},
+                    remote=m.Remote(
+                        host="user@build.host",
+                        opts=[],
+                        sudo_password=None,
+                    ),
                 ),
             ]
         )
