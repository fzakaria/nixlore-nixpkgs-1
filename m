From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: run `nix build` commands in temporary directory
Date: Mon, 16 Jun 2025 10:34:57 +0000
Message-ID: <417203.patch.57772cf0f5c3@nixpkgs.nixlore.dev>
In-Reply-To: <417203@nixpkgs.nixlore.dev>
References: <417203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417203/commits/57772cf0f5c3c5ea5b066a589462a6a048837de6
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to avoid a nasty bug in `nix`, that together with another issue
in `systemd-boot-builder.py` causes a broken generation to be created
that causes further new activations to also be broken.

Fix issue #144811.
---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py    | 13 ++++++++++++-
 .../nixos-rebuild-ng/src/nixos_rebuild/process.py   |  2 ++
 .../ni/nixos-rebuild-ng/src/tests/test_main.py      |  5 +++++
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py       |  2 ++
 4 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index dc95b914b360..344350687774 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -86,7 +86,18 @@ def build_flake(
         flake.to_attr(attr),
         *dict_to_flags(flake_build_flags),
     ]
-    r = run_wrapper(run_args, stdout=PIPE, stderr=PIPE if quiet else None)
+    r = run_wrapper(
+        run_args,
+        stdout=PIPE,
+        stderr=PIPE if quiet else None,
+        # Running build inside tmpdir thanks to this nasty bug from `nix`
+        # that happens when `nix build` is run from a symlink pointing to the
+        # nix store (e.g., /run/opengl-driver/lib)
+        # See:
+        # - https://github.com/NixOS/nix/issues/13367
+        # - https://github.com/NixOS/nixpkgs/issues/144811
+        cwd=tmpdir.TMPDIR_PATH,
+    )
     return Path(r.stdout.strip())
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 462c4178e8f7..43800e50ba09 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -7,6 +7,7 @@ import shlex
 import subprocess
 from collections.abc import Sequence
 from dataclasses import dataclass
+from pathlib import Path
 from typing import Final, Self, TypedDict, Unpack
 
 from . import tmpdir
@@ -67,6 +68,7 @@ class Remote:
 # Not exhaustive, but we can always extend it later.
 class RunKwargs(TypedDict, total=False):
     capture_output: bool
+    cwd: str | Path | None
     stderr: int | None
     stdout: int | None
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 22b7054000a8..914dac8211b7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -11,6 +11,7 @@ import pytest
 from pytest import MonkeyPatch
 
 import nixos_rebuild as nr
+from nixos_rebuild import tmpdir
 
 from .helpers import get_qualified_name
 
@@ -409,6 +410,7 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
                 check=True,
                 stdout=PIPE,
                 stderr=None,
+                cwd=tmpdir.TMPDIR_PATH,
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
@@ -477,6 +479,7 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
                 check=True,
                 stdout=PIPE,
                 stderr=None,
+                cwd=tmpdir.TMPDIR_PATH,
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
@@ -768,6 +771,7 @@ def test_execute_nix_switch_flake_target_host(
                 check=True,
                 stdout=PIPE,
                 stderr=None,
+                cwd=tmpdir.TMPDIR_PATH,
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
@@ -1076,6 +1080,7 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
                 check=True,
                 stdout=PIPE,
                 stderr=None,
+                cwd=tmpdir.TMPDIR_PATH,
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 195f929aaf53..661a19e0b2bf 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -79,6 +79,7 @@ def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) ->
         ],
         stdout=PIPE,
         stderr=None,
+        cwd=ANY,
     )
 
     assert n.build_flake(
@@ -98,6 +99,7 @@ def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) ->
         ],
         stdout=PIPE,
         stderr=PIPE,
+        cwd=ANY,
     )
 
 
