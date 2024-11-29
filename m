From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/41] nixos-rebuild-ng: move default path logic to BuildAttr
Date: Fri, 29 Nov 2024 20:13:50 +0000
Message-ID: <360215.patch.0774b3654697@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/0774b36546976a2a0454f51bec02d1b695c5f9dd
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/models.py               |  6 ++--
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 34 +++++++------------
 .../nixos-rebuild-ng/src/tests/test_models.py |  4 +--
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 12 +++----
 4 files changed, 22 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 59d99230061c..3039a3eafc7f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -47,13 +47,13 @@ class Action(Enum):
 
 @dataclass(frozen=True)
 class BuildAttr:
-    path: Path
+    path: str | Path
     attr: str | None
 
     @classmethod
-    def from_arg(cls, attr: str | None, file: str | None) -> Self | None:
+    def from_arg(cls, attr: str | None, file: str | None) -> Self:
         if not (attr or file):
-            return None
+            return cls("<nixpkgs/nixos>", None)
         return cls(Path(file or "default.nix"), attr)
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index aeaea3bf03c9..f56044451f02 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -239,24 +239,20 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
 
 def nixos_build(
     attr: str,
-    build_attr: BuildAttr | None,
+    build_attr: BuildAttr,
     **nix_flags: Args,
 ) -> Path:
     """Build NixOS attribute using classic Nix.
 
     Returns the built attribute as path.
     """
-    run_args: list[str | Path]
-    if build_attr:
-        run_args = [
-            "nix-build",
-            build_attr.path,
-            "--attr",
-            f"{'.'.join(x for x in [build_attr.attr, attr] if x)}",
-        ]
-    else:
-        run_args = ["nix-build", "<nixpkgs/nixos>", "--attr", attr]
-    run_args += dict_to_flags(nix_flags)
+    run_args = [
+        "nix-build",
+        build_attr.path,
+        "--attr",
+        f"{'.'.join(x for x in [build_attr.attr, attr] if x)}",
+        *dict_to_flags(nix_flags),
+    ]
     r = run_wrapper(run_args, stdout=PIPE)
     return Path(r.stdout.strip())
 
@@ -282,15 +278,11 @@ def nixos_build_flake(
     return Path(r.stdout.strip())
 
 
-def repl(attr: str, build_attr: BuildAttr | None, **nix_flags: Args) -> None:
-    run_args: list[str | Path] = ["nix", "repl", "--file"]
-    if build_attr:
-        run_args.append(build_attr.path)
-        if build_attr.attr:
-            run_args.append(build_attr.attr)
-        run_wrapper([*run_args, *dict_to_flags(nix_flags)])
-    else:
-        run_wrapper([*run_args, "<nixpkgs/nixos>", *dict_to_flags(nix_flags)])
+def repl(attr: str, build_attr: BuildAttr, **nix_flags: Args) -> None:
+    run_args = ["nix", "repl", "--file", build_attr.path]
+    if build_attr.attr:
+        run_args.append(build_attr.attr)
+    run_wrapper([*run_args, *dict_to_flags(nix_flags)])
 
 
 def repl_flake(attr: str, flake: Flake, **flake_flags: Args) -> None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index 1a604ad53164..31920e97a25c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -9,8 +9,8 @@ import nixos_rebuild.models as m
 from .helpers import get_qualified_name
 
 
-def test_building_attr_from_arg() -> None:
-    assert m.BuildAttr.from_arg(None, None) is None
+def test_build_attr_from_arg() -> None:
+    assert m.BuildAttr.from_arg(None, None) == m.BuildAttr("<nixpkgs/nixos>", None)
     assert m.BuildAttr.from_arg("attr", None) == m.BuildAttr(
         Path("default.nix"), "attr"
     )
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 92411a0f5488..e47869867a7e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -229,7 +229,9 @@ def test_nixos_build_flake(mock_run: Any) -> None:
     return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
 )
 def test_nixos_build(mock_run: Any, monkeypatch: Any) -> None:
-    assert n.nixos_build("attr", None, nix_flag="foo") == Path("/path/to/file")
+    assert n.nixos_build(
+        "attr", m.BuildAttr("<nixpkgs/nixos>", None), nix_flag="foo"
+    ) == Path("/path/to/file")
     mock_run.assert_called_with(
         ["nix-build", "<nixpkgs/nixos>", "--attr", "attr", "--nix-flag", "foo"],
         stdout=PIPE,
@@ -241,16 +243,10 @@ def test_nixos_build(mock_run: Any, monkeypatch: Any) -> None:
         stdout=PIPE,
     )
 
-    n.nixos_build("attr", m.BuildAttr(Path("file"), None))
-    mock_run.assert_called_with(
-        ["nix-build", Path("file"), "--attr", "attr"],
-        stdout=PIPE,
-    )
-
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 def test_repl(mock_run: Any) -> None:
-    n.repl("attr", None, nix_flag=True)
+    n.repl("attr", m.BuildAttr("<nixpkgs/nixos>", None), nix_flag=True)
     mock_run.assert_called_with(
         ["nix", "repl", "--file", "<nixpkgs/nixos>", "--nix-flag"]
     )
