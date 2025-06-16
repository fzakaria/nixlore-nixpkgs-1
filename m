From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild-ng: fix switch inside a path symlinked to nix store
Date: Mon, 16 Jun 2025 10:01:47 +0000
Message-ID: <417191.patch.96bc121b5058@nixpkgs.nixlore.dev>
In-Reply-To: <417191@nixpkgs.nixlore.dev>
References: <417191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417191/commits/96bc121b5058509c61687798b02250141295f118
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #375493 was introduced to fix an issue of different behavior between
`nixos-rebuild repl` and `nixos-rebuild switch` by forcing usage of
`git+file://` protocol when evaluating the Flake. This sadly
reintroduced an older issue from the original `nixos-rebuild` that is
caused by a pretty nasty bug in `nix`:
- https://github.com/NixOS/nixpkgs/issues/144811

Let's do the same fix we did for `nixos-rebuild` and just stopping
normalizing the Flake (https://github.com/NixOS/nixpkgs/pull/153515).
This will bring back the original issues this code is supposed to fix,
but I argue that a difference between `nixos-rebuild repl` and
`nixos-rebuild switch` is better than having a broken system.
---
 .../src/nixos_rebuild/models.py               | 68 +++++--------------
 .../nixos-rebuild-ng/src/tests/test_models.py | 63 ++---------------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 12 ++--
 3 files changed, 25 insertions(+), 118 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 0d67bc81aed9..6bfce0be0d64 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -61,45 +61,6 @@ class BuildAttr:
         return cls(Path(file or "default.nix"), attr)
 
 
-def discover_git(location: Path) -> Path | None:
-    """
-    Discover the current git repository in the given location.
-    """
-    current = location.resolve()
-    previous = None
-
-    while current.is_dir() and current != previous:
-        dotgit = current / ".git"
-        if dotgit.is_dir():
-            return current
-        elif dotgit.is_file():  # this is a worktree
-            with dotgit.open() as f:
-                dotgit_content = f.read().strip()
-                if dotgit_content.startswith("gitdir: "):
-                    return Path(dotgit_content.split("gitdir: ")[1])
-        previous = current
-        current = current.parent
-
-    return None
-
-
-def discover_closest_flake(location: Path) -> Path | None:
-    """
-    Discover the closest flake.nix file starting from the given location upwards.
-    """
-    current = location.resolve()
-    previous = None
-
-    while current.is_dir() and current != previous:
-        flake_file = current / "flake.nix"
-        if flake_file.is_file():
-            return current
-        previous = current
-        current = current.parent
-
-    return None
-
-
 @dataclass(frozen=True)
 class Flake:
     path: Path | str
@@ -127,19 +88,22 @@ class Flake:
         if ":" in path_str:
             return cls(path_str, nixos_attr)
         else:
-            path = Path(path_str)
-            git_repo = discover_git(path)
-            if git_repo is not None:
-                url = f"git+file://{git_repo}"
-                flake_path = discover_closest_flake(path)
-                if (
-                    flake_path is not None
-                    and flake_path != git_repo
-                    and flake_path.is_relative_to(git_repo)
-                ):
-                    url += f"?dir={flake_path.relative_to(git_repo)}"
-                return cls(url, nixos_attr)
-            return cls(path, nixos_attr)
+            # Since we use builtins.getFlake we have behavior differences
+            # between normal nix build and the nix repl because
+            # builtins.getFlake won't pick up local flakes as git+file
+            # but assumes path:// flakes instead.
+            # This can have surprising effects such as beeing able to access
+            # untracked files that would lead to build failures otherwise
+            # or copying large files to the nix store.
+            # We could force git+file:// protocol to fix this, but thanks to
+            # another issue in nix this causes a nasty issue where
+            # nixos-rebuild is run inside a symlink to a nix store path
+            # (e.g. /run/opengl-driver/lib).
+            # See:
+            # - https://github.com/NixOS/nixpkgs/pull/375493
+            # - https://github.com/NixOS/nixpkgs/pull/410498
+            # - https://github.com/NixOS/nixpkgs/issues/93694
+            return cls(Path(path_str), nixos_attr)
 
     @classmethod
     def from_arg(cls, flake_arg: Any, target_host: Remote | None) -> Self | None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index 2cc450e00a36..b5498077c7ae 100644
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
         Path("/path/to/flake"), 'nixosConfigurations."attr"'
     )
@@ -40,35 +36,12 @@ def test_flake_parse(tmpdir: Path, monkeypatch: MonkeyPatch) -> None:
     assert m.Flake.parse("/path/to/flake", lambda: "hostname") == m.Flake(
         Path("/path/to/flake"), 'nixosConfigurations."hostname"'
     )
-    # change directory to tmpdir
-    with monkeypatch.context() as patch_context:
-        patch_context.chdir(tmpdir)
-        assert m.Flake.parse(".#attr") == m.Flake(
-            Path("."), 'nixosConfigurations."attr"'
-        )
-        assert m.Flake.parse("#attr") == m.Flake(
-            Path("."), 'nixosConfigurations."attr"'
-        )
-        assert m.Flake.parse(".") == m.Flake(Path("."), 'nixosConfigurations."default"')
     assert m.Flake.parse("path:/to/flake#attr") == m.Flake(
         "path:/to/flake", 'nixosConfigurations."attr"'
     )
     assert m.Flake.parse("github:user/repo/branch") == m.Flake(
         "github:user/repo/branch", 'nixosConfigurations."default"'
     )
-    git_root = tmpdir / "git_root"
-    git_root.mkdir()
-    (git_root / ".git").mkdir()
-    assert m.Flake.parse(str(git_root)) == m.Flake(
-        f"git+file://{git_root}", 'nixosConfigurations."default"'
-    )
-
-    work_tree = tmpdir / "work_tree"
-    work_tree.mkdir()
-    (work_tree / ".git").write_text("gitdir: /path/to/git", "utf-8")
-    assert m.Flake.parse(str(work_tree)) == m.Flake(
-        "git+file:///path/to/git", 'nixosConfigurations."default"'
-    )
 
 
 def test_flake_to_attr() -> None:
@@ -81,9 +54,7 @@ def test_flake_to_attr() -> None:
 
 
 @patch("platform.node", autospec=True)
-def test_flake_from_arg(
-    mock_node: Mock, monkeypatch: MonkeyPatch, tmpdir: Path
-) -> None:
+def test_flake_from_arg(mock_node: Mock) -> None:
     mock_node.return_value = "hostname"
 
     # Flake string
@@ -95,11 +66,9 @@ def test_flake_from_arg(
     assert m.Flake.from_arg(False, None) is None
 
     # True
-    with monkeypatch.context() as patch_context:
-        patch_context.chdir(tmpdir)
-        assert m.Flake.from_arg(True, None) == m.Flake(
-            Path("."), 'nixosConfigurations."hostname"'
-        )
+    assert m.Flake.from_arg(True, None) == m.Flake(
+        Path("."), 'nixosConfigurations."hostname"'
+    )
 
     # None when we do not have /etc/nixos/flake.nix
     with patch(
@@ -109,28 +78,6 @@ def test_flake_from_arg(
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
-            "git+file:///etc/nixos", 'nixosConfigurations."hostname"'
-        )
-
     with (
         patch(
             "pathlib.Path.exists",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 195f929aaf53..c50839b78fc4 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -56,8 +56,7 @@ def test_build(mock_run: Mock) -> None:
     autospec=True,
     return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
 )
-def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
-    monkeypatch.chdir(tmpdir)
+def test_build_flake(mock_run: Mock) -> None:
     flake = m.Flake.parse(".#hostname")
 
     assert n.build_flake(
@@ -193,10 +192,7 @@ def test_build_remote(
     autospec=True,
     return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
 )
-def test_build_remote_flake(
-    mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path
-) -> None:
-    monkeypatch.chdir(tmpdir)
+def test_build_remote_flake(mock_run: Mock, monkeypatch: MonkeyPatch) -> None:
     flake = m.Flake.parse(".#hostname")
     build_host = m.Remote("user@host", [], None)
     monkeypatch.setenv("NIX_SSHOPTS", "--ssh opts")
@@ -318,7 +314,7 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 def test_edit(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
     # Flake
-    flake = m.Flake.parse(f"{tmpdir}#attr")
+    flake = m.Flake.parse("#attr")
     n.edit(flake, {"commit_lock_file": True})
     mock_run.assert_called_with(
         [
@@ -328,7 +324,7 @@ def test_edit(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) -> None:
             "edit",
             "--commit-lock-file",
             "--",
-            f'{tmpdir}#nixosConfigurations."attr"',
+            '.#nixosConfigurations."attr"',
         ],
         check=False,
     )
