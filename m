From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos-rebuild-ng: fix repl behaving differently on git flakes than build commands"
Date: Sat, 24 May 2025 11:13:22 +0000
Message-ID: <410487.patch.2089b0cf20f5@nixpkgs.nixlore.dev>
In-Reply-To: <410487@nixpkgs.nixlore.dev>
References: <410487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410487/commits/2089b0cf20f5ecbfce194dbc600e5362c473a190
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8e2bc8eed7fadaddc9960f2d117186420fe8067a.
---
 .../src/nixos_rebuild/models.py               | 31 ++--------
 .../nixos-rebuild-ng/src/tests/test_models.py | 62 +++----------------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 12 ++--
 3 files changed, 16 insertions(+), 89 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 3fe47acc1bb6..95690dc2ddc7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -61,25 +61,6 @@ class BuildAttr:
         return cls(Path(file or "default.nix"), attr)
 
 
-def discover_git(location: Path) -> str | None:
-    current = location.resolve()
-    previous = None
-
-    while current.is_dir() and current != previous:
-        dotgit = current / ".git"
-        if dotgit.is_dir():
-            return str(current)
-        elif dotgit.is_file():  # this is a worktree
-            with dotgit.open() as f:
-                dotgit_content = f.read().strip()
-                if dotgit_content.startswith("gitdir: "):
-                    return dotgit_content.split("gitdir: ")[1]
-        previous = current
-        current = current.parent
-
-    return None
-
-
 @dataclass(frozen=True)
 class Flake:
     path: Path | str
@@ -103,15 +84,11 @@ class Flake:
         assert m is not None, f"got no matches for {flake_str}"
         attr = m.group("attr")
         nixos_attr = f"nixosConfigurations.{attr or hostname_fn() or 'default'}"
-        path_str = m.group("path")
-        if ":" in path_str:
-            return cls(path_str, nixos_attr)
-        else:
-            path = Path(path_str)
-            git_repo = discover_git(path)
-            if git_repo is not None:
-                return cls(f"git+file://{git_repo}", nixos_attr)
+        path = m.group("path")
+        if ":" in path:
             return cls(path, nixos_attr)
+        else:
+            return cls(Path(path), nixos_attr)
 
     @classmethod
     def from_arg(cls, flake_arg: Any, target_host: Remote | None) -> Self | None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index cf9c052c709b..0ea274351d3f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -2,12 +2,8 @@ import subprocess
 from pathlib import Path
 from unittest.mock import Mock, patch
 
-from pytest import MonkeyPatch
-
 import nixos_rebuild.models as m
 
-from .helpers import get_qualified_name
-
 
 def test_build_attr_from_arg() -> None:
     assert m.BuildAttr.from_arg(None, None) == m.BuildAttr("<nixpkgs/nixos>", None)
@@ -30,7 +26,7 @@ def test_build_attr_to_attr() -> None:
     )
 
 
-def test_flake_parse(tmpdir: Path, monkeypatch: MonkeyPatch) -> None:
+def test_flake_parse() -> None:
     assert m.Flake.parse("/path/to/flake#attr") == m.Flake(
         Path("/path/to/flake"), "nixosConfigurations.attr"
     )
@@ -40,31 +36,15 @@ def test_flake_parse(tmpdir: Path, monkeypatch: MonkeyPatch) -> None:
     assert m.Flake.parse("/path/to/flake", lambda: "hostname") == m.Flake(
         Path("/path/to/flake"), "nixosConfigurations.hostname"
     )
-    # change directory to tmpdir
-    with monkeypatch.context() as patch_context:
-        patch_context.chdir(tmpdir)
-        assert m.Flake.parse(".#attr") == m.Flake(Path("."), "nixosConfigurations.attr")
-        assert m.Flake.parse("#attr") == m.Flake(Path("."), "nixosConfigurations.attr")
-        assert m.Flake.parse(".") == m.Flake(Path("."), "nixosConfigurations.default")
+    assert m.Flake.parse(".#attr") == m.Flake(Path("."), "nixosConfigurations.attr")
+    assert m.Flake.parse("#attr") == m.Flake(Path("."), "nixosConfigurations.attr")
+    assert m.Flake.parse(".") == m.Flake(Path("."), "nixosConfigurations.default")
     assert m.Flake.parse("path:/to/flake#attr") == m.Flake(
         "path:/to/flake", "nixosConfigurations.attr"
     )
     assert m.Flake.parse("github:user/repo/branch") == m.Flake(
         "github:user/repo/branch", "nixosConfigurations.default"
     )
-    git_root = tmpdir / "git_root"
-    git_root.mkdir()
-    (git_root / ".git").mkdir()
-    assert m.Flake.parse(str(git_root)) == m.Flake(
-        f"git+file://{git_root}", "nixosConfigurations.default"
-    )
-
-    work_tree = tmpdir / "work_tree"
-    work_tree.mkdir()
-    (work_tree / ".git").write_text("gitdir: /path/to/git", "utf-8")
-    assert m.Flake.parse(str(work_tree)) == m.Flake(
-        "git+file:///path/to/git", "nixosConfigurations.default"
-    )
 
 
 def test_flake_to_attr() -> None:
@@ -77,9 +57,7 @@ def test_flake_to_attr() -> None:
 
 
 @patch("platform.node", autospec=True)
-def test_flake_from_arg(
-    mock_node: Mock, monkeypatch: MonkeyPatch, tmpdir: Path
-) -> None:
+def test_flake_from_arg(mock_node: Mock) -> None:
     mock_node.return_value = "hostname"
 
     # Flake string
@@ -91,11 +69,9 @@ def test_flake_from_arg(
     assert m.Flake.from_arg(False, None) is None
 
     # True
-    with monkeypatch.context() as patch_context:
-        patch_context.chdir(tmpdir)
-        assert m.Flake.from_arg(True, None) == m.Flake(
-            Path("."), "nixosConfigurations.hostname"
-        )
+    assert m.Flake.from_arg(True, None) == m.Flake(
+        Path("."), "nixosConfigurations.hostname"
+    )
 
     # None when we do not have /etc/nixos/flake.nix
     with patch(
@@ -105,28 +81,6 @@ def test_flake_from_arg(
     ):
         assert m.Flake.from_arg(None, None) is None
 
-    # None when we have a file in /etc/nixos/flake.nix
-    with (
-        patch(
-            "pathlib.Path.exists",
-            autospec=True,
-            return_value=True,
-        ),
-        patch(
-            "pathlib.Path.is_symlink",
-            autospec=True,
-            return_value=False,
-        ),
-        patch(
-            get_qualified_name(m.discover_git),
-            autospec=True,
-            return_value="/etc/nixos",
-        ),
-    ):
-        assert m.Flake.from_arg(None, None) == m.Flake(
-            "git+file:///etc/nixos", "nixosConfigurations.hostname"
-        )
-
     with (
         patch(
             "pathlib.Path.exists",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 2180abd55d71..916a64f3099e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -52,8 +52,7 @@ def test_build(mock_run: Mock) -> None:
     autospec=True,
     return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
 )
-def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
-    monkeypatch.chdir(tmpdir)
+def test_build_flake(mock_run: Mock) -> None:
     flake = m.Flake.parse(".#hostname")
 
     assert n.build_flake(
@@ -169,10 +168,7 @@ def test_build_remote(
     autospec=True,
     return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
 )
-def test_build_remote_flake(
-    mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path
-) -> None:
-    monkeypatch.chdir(tmpdir)
+def test_build_remote_flake(mock_run: Mock, monkeypatch: Mock) -> None:
     flake = m.Flake.parse(".#hostname")
     build_host = m.Remote("user@host", [], None)
     monkeypatch.setenv("NIX_SSHOPTS", "--ssh opts")
@@ -294,7 +290,7 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 def test_edit(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
     # Flake
-    flake = m.Flake.parse(f"{tmpdir}#attr")
+    flake = m.Flake.parse(".#attr")
     n.edit(flake, {"commit_lock_file": True})
     mock_run.assert_called_with(
         [
@@ -304,7 +300,7 @@ def test_edit(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
             "edit",
             "--commit-lock-file",
             "--",
-            f"{tmpdir}#nixosConfigurations.attr",
+            ".#nixosConfigurations.attr",
         ],
         check=False,
     )
