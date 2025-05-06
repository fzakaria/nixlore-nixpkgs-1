From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-rebuild-ng: also change switch_to_configuration for TransferMode.BASTION
Date: Tue, 06 May 2025 23:51:21 +0000
Message-ID: <404789.patch.3fd19ccf8ff0@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789/commits/3fd19ccf8ff0702de2a230fad92df9904467750f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/nixos-rebuild.8.scd   |  6 +--
 .../src/nixos_rebuild/__init__.py             |  5 ++-
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 37 +++++++++++++++----
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 37 ++++++++++++++++++-
 4 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
index 199d97d90d7d..02cbcd170210 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
@@ -274,9 +274,9 @@ It must be one of the following:
 	  depend in the localhost network, however the build host needs to be
 	  configured to communicate with target host directly (e.g., having the
 	  keys in build host or configuring SSH Agent Forwarding, adding the
-	  target host to `authorized_keys`, etc). This was also the only mode
-	  available in legacy *nixos-rebuild*, so if you want to keep the same
-	  workflow this is the mode that should be used.
+	  target host to `authorized_keys`) and also either support for
+	  password-less _sudo_ (with *--sudo* flag) or using an user with
+	  _root_ permissions if you want to activate the configuration.
 
 *--use-substitutes*
 	When set, nixos-rebuild will add *--use-substitutes* to each invocation
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 7fefb16d9577..19a11ff264a4 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -408,6 +408,7 @@ def execute(argv: list[str]) -> None:
             dry_run = action == Action.DRY_BUILD
             no_link = action in (Action.SWITCH, Action.BOOT)
             rollback = bool(args.rollback)
+            transfer_mode = TransferMode(args.transfer_mode)
 
             def validate_image_variant(variants: ImageVariants) -> None:
                 if args.image_variant not in variants:
@@ -502,7 +503,7 @@ def execute(argv: list[str]) -> None:
                     to_host=target_host,
                     from_host=build_host,
                     copy_flags=copy_flags,
-                    transfer_mode=TransferMode(args.transfer_mode),
+                    transfer_mode=transfer_mode,
                 )
                 if action in (Action.SWITCH, Action.BOOT):
                     nix.set_profile(
@@ -523,9 +524,11 @@ def execute(argv: list[str]) -> None:
                         path_to_config,
                         action,
                         target_host=target_host,
+                        build_host=build_host,
                         sudo=args.sudo,
                         specialisation=args.specialisation,
                         install_bootloader=args.install_bootloader,
+                        transfer_mode=transfer_mode,
                     )
                     print_result("Done. The new configuration is", path_to_config)
                 case Action.BUILD:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 1ba55e3effb9..6c824daabdca 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -242,13 +242,12 @@ def copy_closure(
         case (Remote(_), Remote(_), TransferMode.DEFAULT):
             # With newer Nix, use `nix copy` instead of `nix-copy-closure`
             # since it supports `--to` and `--from` at the same time
-            # TODO: once we drop Nix 2.3 from nixpkgs, remove support for
-            # `nix-copy-closure`
             nix_copy(from_host, to_host)
         case (Remote(_), Remote(_), TransferMode.NIX_2_3):
             # With older Nix, we need to copy from to local and local to
             # host. This means it is slower and need additional disk space
             # in local
+            # TODO: remove once we drop Nix 2.3 from nixpkgs
             nix_copy_closure(from_host=from_host)
             nix_copy_closure(to_host=to_host)
         case (Remote(_), Remote(_), TransferMode.BASTION):
@@ -641,10 +640,12 @@ def set_profile(
 def switch_to_configuration(
     path_to_config: Path,
     action: Literal[Action.SWITCH, Action.BOOT, Action.TEST, Action.DRY_ACTIVATE],
+    build_host: Remote | None,
     target_host: Remote | None,
     sudo: bool,
     install_bootloader: bool = False,
     specialisation: str | None = None,
+    transfer_mode: TransferMode = TransferMode.DEFAULT,
 ) -> None:
     """Call `<config>/bin/switch-to-configuration <action>`.
 
@@ -674,12 +675,32 @@ def switch_to_configuration(
         )
         cmd = []
 
-    run_wrapper(
-        [*cmd, path_to_config / "bin/switch-to-configuration", str(action)],
-        extra_env={"NIXOS_INSTALL_BOOTLOADER": "1" if install_bootloader else "0"},
-        remote=target_host,
-        sudo=sudo,
-    )
+    if transfer_mode == TransferMode.BASTION and build_host and target_host:
+        run_wrapper(
+            [
+                "ssh",
+                *target_host.opts,
+                target_host.host,
+                "--",
+                # XXX: we are neither passing the sudo password nor allocating
+                # a pseudo-TTY here, so the only way this will work is if the
+                # bastion host is configured for password-less sudo
+                "sudo" if sudo else "",
+                "env",
+                f"NIXOS_INSTALL_BOOTLOADER={'1' if install_bootloader else '0'}",
+                *cmd,
+                path_to_config / "bin/switch-to-configuration",
+                str(action),
+            ],
+            remote=build_host,
+        )
+    else:
+        run_wrapper(
+            [*cmd, path_to_config / "bin/switch-to-configuration", str(action)],
+            extra_env={"NIXOS_INSTALL_BOOTLOADER": "1" if install_bootloader else "0"},
+            remote=target_host,
+            sudo=sudo,
+        )
 
 
 def upgrade_channels(all_channels: bool = False) -> None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 9f6882f46e61..30f09d0ed859 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -763,6 +763,7 @@ def test_switch_to_configuration_without_systemd_run(
             profile_path,
             m.Action.SWITCH,
             sudo=False,
+            build_host=None,
             target_host=None,
             specialisation=None,
             install_bootloader=False,
@@ -779,6 +780,7 @@ def test_switch_to_configuration_without_systemd_run(
             config_path,
             m.Action.BOOT,
             sudo=False,
+            build_host=None,
             target_host=None,
             specialisation="special",
         )
@@ -797,6 +799,7 @@ def test_switch_to_configuration_without_systemd_run(
             Path("/path/to/config"),
             m.Action.TEST,
             sudo=True,
+            build_host=None,
             target_host=target_host,
             install_bootloader=True,
             specialisation="special",
@@ -827,6 +830,7 @@ def test_switch_to_configuration_with_systemd_run(
             profile_path,
             m.Action.SWITCH,
             sudo=False,
+            build_host=None,
             target_host=None,
             specialisation=None,
             install_bootloader=False,
@@ -842,7 +846,7 @@ def test_switch_to_configuration_with_systemd_run(
         remote=None,
     )
 
-    target_host = m.Remote("user@localhost", [], None)
+    target_host = m.Remote("target@localhost", [], None)
     with monkeypatch.context() as mp:
         mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
         mp.setenv("PATH", "/path/to/bin")
@@ -852,6 +856,7 @@ def test_switch_to_configuration_with_systemd_run(
             Path("/path/to/config"),
             m.Action.TEST,
             sudo=True,
+            build_host=None,
             target_host=target_host,
             install_bootloader=True,
             specialisation="special",
@@ -867,6 +872,36 @@ def test_switch_to_configuration_with_systemd_run(
         remote=target_host,
     )
 
+    build_host = m.Remote("build@localhost", [], None)
+    with monkeypatch.context() as mp:
+        mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
+        mp.setenv("PATH", "/path/to/bin")
+        mp.setattr(Path, Path.exists.__name__, lambda self: True)
+
+        n.switch_to_configuration(
+            Path("/path/to/config"),
+            m.Action.TEST,
+            sudo=True,
+            build_host=build_host,
+            target_host=target_host,
+            install_bootloader=True,
+            transfer_mode=m.TransferMode.BASTION,
+        )
+    mock_run.assert_called_with(
+        [
+            "ssh",
+            "target@localhost",
+            "--",
+            "sudo",
+            "env",
+            "NIXOS_INSTALL_BOOTLOADER=1",
+            *n.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+            config_path / "/path/to/config/bin/switch-to-configuration",
+            "test",
+        ],
+        remote=build_host,
+    )
+
 
 @patch(
     "pathlib.Path.glob",
