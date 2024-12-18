From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild-ng: add nix-output-monitor as an optional dependency
Date: Wed, 18 Dec 2024 23:23:53 +0000
Message-ID: <366364.patch.9a22f91cbbd6@nixpkgs.nixlore.dev>
In-Reply-To: <366364@nixpkgs.nixlore.dev>
References: <366364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366364/commits/9a22f91cbbd64e184f4acc2b5b4061d18fecf478
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `nixos-rebuild-ng` with `withNom = true` and using
`--build-graph nom` will allow for a better output during building.

For more details: https://github.com/maralorn/nix-output-monitor.
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix  | 29 ++++++++++++-------
 .../src/nixos_rebuild/__init__.py             | 15 +++++++++-
 .../src/nixos_rebuild/constants.py            |  1 +
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  9 ++++--
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 23 +++++++++++++++
 5 files changed, 62 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index df33313193fe..3afca45470f5 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -6,11 +6,13 @@
   mkShell,
   nix,
   nixosTests,
+  nix-output-monitor,
   python3,
   python3Packages,
   runCommand,
   scdoc,
   withNgSuffix ? true,
+  withNom ? false,
   withReexec ? false,
   withShellFiles ? true,
   # Very long tmp dirs lead to "too long for Unix domain socket"
@@ -41,22 +43,27 @@ python3Packages.buildPythonApplication rec {
     scdoc
   ];
 
-  propagatedBuildInputs = [
-    # Make sure that we use the Nix package we depend on, not something
-    # else from the PATH for nix-{env,instantiate,build}. This is
-    # important, because NixOS defaults the architecture of the rebuilt
-    # system to the architecture of the nix-* binaries used. So if on an
-    # amd64 system the user has an i686 Nix package in her PATH, then we
-    # would silently downgrade the whole system to be i686 NixOS on the
-    # next reboot.
-    # The binary will be included in the wrapper for Python.
-    nix
-  ];
+  propagatedBuildInputs =
+    [
+      # Make sure that we use the Nix package we depend on, not something
+      # else from the PATH for nix-{env,instantiate,build}. This is
+      # important, because NixOS defaults the architecture of the rebuilt
+      # system to the architecture of the nix-* binaries used. So if on an
+      # amd64 system the user has an i686 Nix package in her PATH, then we
+      # would silently downgrade the whole system to be i686 NixOS on the
+      # next reboot.
+      # The binary will be included in the wrapper for Python.
+      nix
+    ]
+    ++ lib.optionals withNom [
+      nix-output-monitor
+    ];
 
   postPatch = ''
     substituteInPlace nixos_rebuild/constants.py \
       --subst-var-by executable ${executable} \
       --subst-var-by withNix218 ${lib.boolToString withNix218} \
+      --subst-var-by withNom ${lib.boolToString withNom} \
       --subst-var-by withReexec ${lib.boolToString withReexec} \
       --subst-var-by withShellFiles ${lib.boolToString withShellFiles}
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 2faa0771f870..38ce5fd6397d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -8,7 +8,13 @@ from subprocess import CalledProcessError, run
 from typing import assert_never
 
 from . import nix, tmpdir
-from .constants import EXECUTABLE, WITH_NIX_2_18, WITH_REEXEC, WITH_SHELL_FILES
+from .constants import (
+    EXECUTABLE,
+    WITH_NIX_2_18,
+    WITH_NOM,
+    WITH_REEXEC,
+    WITH_SHELL_FILES,
+)
 from .models import Action, BuildAttr, Flake, NRError, Profile
 from .process import Remote, cleanup_ssh
 from .utils import Args, LogFormatter, tabulate
@@ -176,6 +182,10 @@ def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentPa
         "--target-host", help="Specifies host to activate the configuration"
     )
     main_parser.add_argument("--no-build-nix", action="store_true", help="Deprecated")
+    build_graph_choices = ["nix", "nom"] if WITH_NOM else ["nix"]
+    main_parser.add_argument(
+        "--build-graph", choices=build_graph_choices, help="Build graph to print"
+    )
     main_parser.add_argument("action", choices=Action.values(), nargs="?")
 
     return main_parser, sub_parsers
@@ -305,6 +315,7 @@ def execute(argv: list[str]) -> None:
     build_flags = common_build_flags | vars(args_groups["classic_build_flags"])
     flake_build_flags = common_build_flags | vars(args_groups["flake_build_flags"])
     copy_flags = common_flags | vars(args_groups["copy_flags"])
+    nom = args.build_graph == "nom"
 
     if args.upgrade or args.upgrade_all:
         nix.upgrade_channels(bool(args.upgrade_all))
@@ -391,6 +402,7 @@ def execute(argv: list[str]) -> None:
                     path_to_config = nix.build_flake(
                         attr,
                         flake,
+                        nom=nom,
                         no_link=no_link,
                         dry_run=dry_run,
                         **flake_build_flags,
@@ -408,6 +420,7 @@ def execute(argv: list[str]) -> None:
                     path_to_config = nix.build(
                         attr,
                         build_attr,
+                        nom=nom,
                         no_out_link=no_link,
                         dry_run=dry_run,
                         **build_flags,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index b02d918ab3b4..8a8afae4f98a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -5,5 +5,6 @@ EXECUTABLE = "@executable@"
 # Use either `== "true"` if the default (e.g.: `python -m nixos_rebuld`) is
 # `False` or `!= "false"` if the default is `True`
 WITH_NIX_2_18 = "@withNix218@" != "false"  # type: ignore
+WITH_NOM = "@withNom@" == "true"
 WITH_REEXEC = "@withReexec@" == "true"  # type: ignore
 WITH_SHELL_FILES = "@withShellFiles@" == "true"  # type: ignore
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index c26a771c26f8..b222d541a8fb 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -32,6 +32,7 @@ logger = logging.getLogger(__name__)
 def build(
     attr: str,
     build_attr: BuildAttr,
+    nom: bool = False,
     **build_flags: Args,
 ) -> Path:
     """Build NixOS attribute using classic Nix.
@@ -39,7 +40,7 @@ def build(
     Returns the built attribute as path.
     """
     run_args = [
-        "nix-build",
+        "nom-build" if nom else "nix-build",
         build_attr.path,
         "--attr",
         build_attr.to_attr(attr),
@@ -52,15 +53,17 @@ def build(
 def build_flake(
     attr: str,
     flake: Flake,
+    nom: bool = False,
     **flake_build_flags: Args,
 ) -> Path:
     """Build NixOS attribute using Flakes.
 
     Returns the built attribute as path.
     """
+    flake_flags = FLAKE_FLAGS if not nom else []
     run_args = [
-        "nix",
-        *FLAKE_FLAGS,
+        "nom" if nom else "nix",
+        *flake_flags,
         "build",
         "--print-out-paths",
         flake.to_attr(attr),
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index c2bef1fffe97..078fa1713c55 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -43,6 +43,16 @@ def test_build(mock_run: Any, monkeypatch: Any) -> None:
         stdout=PIPE,
     )
 
+    assert n.build(
+        "config.system.build.attr",
+        m.BuildAttr(Path("file"), "preAttr"),
+        nom=True,
+    ) == Path("/path/to/file")
+    mock_run.assert_called_with(
+        ["nom-build", Path("file"), "--attr", "preAttr.config.system.build.attr"],
+        stdout=PIPE,
+    )
+
 
 @patch(
     get_qualified_name(n.run_wrapper, n),
@@ -73,6 +83,19 @@ def test_build_flake(mock_run: Any) -> None:
         stdout=PIPE,
     )
 
+    assert n.build_flake("config.system.build.toplevel", flake, nom=True) == Path(
+        "/path/to/file"
+    )
+    mock_run.assert_called_with(
+        [
+            "nom",
+            "build",
+            "--print-out-paths",
+            ".#nixosConfigurations.hostname.config.system.build.toplevel",
+        ],
+        stdout=PIPE,
+    )
+
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 @patch(get_qualified_name(n.uuid4, n), autospec=True)
