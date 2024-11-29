From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/41] nixos-rebuild-ng: use `nix build` for remote builds in Flakes, fix remote args
Date: Fri, 29 Nov 2024 20:14:00 +0000
Message-ID: <360215.patch.34cda442082f@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/34cda442082f6ac50ef3196149dd5e8343789e59
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  9 +++++++-
 .../src/nixos_rebuild/process.py              | 12 ++++++++++-
 .../nixos-rebuild-ng/src/tests/test_main.py   | 21 ++++---------------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 10 ++++++++-
 .../src/tests/test_process.py                 | 13 +++---------
 5 files changed, 35 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 2f86bf02faa6..11d13502e13c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -333,7 +333,14 @@ def nixos_remote_build_flake(
     drv = Path(r.stdout.strip())
     copy_closure(drv, to_host=build_host, from_host=None, **(copy_flags or {}))
     r = run_wrapper(
-        ["nix-store", "--realise", drv, *dict_to_flags(build_flags or {})],
+        [
+            "nix",
+            *FLAKE_FLAGS,
+            "build",
+            f"{drv}^*",
+            "--print-out-paths",
+            *dict_to_flags(build_flags or {}),
+        ],
         remote=build_host,
         stdout=PIPE,
     )
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index ed51f1e87937..05d2840529a1 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -1,5 +1,6 @@
 import logging
 import os
+import shlex
 import subprocess
 from dataclasses import dataclass
 from getpass import getpass
@@ -91,7 +92,16 @@ def run_wrapper(
                 input = remote.sudo_password + "\n"
             else:
                 args = ["sudo", *args]
-        args = ["ssh", *remote.opts, remote.host, "--", *args]
+        args = [
+            "ssh",
+            *remote.opts,
+            remote.host,
+            "--",
+            # sadly SSH just join all remaining parameters, expanding glob and
+            # ignoring quotes
+            # so we need to use shlex.join() to safely join the arguments
+            shlex.join(str(a) for a in args),
+        ]
     else:
         if extra_env:
             env = os.environ | extra_env
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 020fbe0a8cd3..70fc0e7045ea 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -282,12 +282,7 @@ def test_execute_nix_switch_flake_target_host(
                     "ControlPersist=60",
                     "user@localhost",
                     "--",
-                    "sudo",
-                    "nix-env",
-                    "-p",
-                    Path("/nix/var/nix/profiles/system"),
-                    "--set",
-                    config_path,
+                    f"sudo nix-env -p /nix/var/nix/profiles/system --set {config_path}",
                 ],
                 check=True,
                 **DEFAULT_RUN_KWARGS,
@@ -303,11 +298,7 @@ def test_execute_nix_switch_flake_target_host(
                     "ControlPersist=60",
                     "user@localhost",
                     "--",
-                    "sudo",
-                    "env",
-                    "NIXOS_INSTALL_BOOTLOADER=0",
-                    config_path / "bin/switch-to-configuration",
-                    "switch",
+                    f"sudo env NIXOS_INSTALL_BOOTLOADER=0 {config_path / 'bin/switch-to-configuration'} switch",
                 ],
                 check=True,
                 **DEFAULT_RUN_KWARGS,
@@ -346,7 +337,6 @@ def test_execute_nix_switch_flake_build_host(
             "switch",
             "--flake",
             "/path/to/config#hostname",
-            "--use-remote-sudo",
             "--build-host",
             "user@localhost",
         ]
@@ -384,9 +374,7 @@ def test_execute_nix_switch_flake_build_host(
                     "ControlPersist=60",
                     "user@localhost",
                     "--",
-                    "nix-store",
-                    "--realise",
-                    config_path,
+                    f"nix --extra-experimental-features 'nix-command flakes' build '{config_path}^*' --print-out-paths",
                 ],
                 check=True,
                 stdout=PIPE,
@@ -394,7 +382,6 @@ def test_execute_nix_switch_flake_build_host(
             ),
             call(
                 [
-                    "sudo",
                     "nix-env",
                     "-p",
                     Path("/nix/var/nix/profiles/system"),
@@ -405,7 +392,7 @@ def test_execute_nix_switch_flake_build_host(
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
-                ["sudo", config_path / "bin/switch-to-configuration", "switch"],
+                [config_path / "bin/switch-to-configuration", "switch"],
                 check=True,
                 **DEFAULT_RUN_KWARGS,
             ),
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index c10aa7c28c5f..5a5ee01cb974 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -306,7 +306,15 @@ def test_nixos_remote_build_flake(mock_run: Any) -> None:
                 remote=None,
             ),
             call(
-                ["nix-store", "--realise", Path("/path/to/file"), "--build"],
+                [
+                    "nix",
+                    "--extra-experimental-features",
+                    "nix-command flakes",
+                    "build",
+                    "/path/to/file^*",
+                    "--print-out-paths",
+                    "--build",
+                ],
                 remote=build_host,
                 stdout=PIPE,
             ),
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index 6987aac9283b..57d3865bcef4 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -40,12 +40,12 @@ def test_run(mock_run: Any) -> None:
     )
 
     p.run_wrapper(
-        ["test", "--with", "flags"],
+        ["test", "--with", "some flags"],
         check=True,
         remote=m.Remote("user@localhost", ["--ssh", "opt"], "password"),
     )
     mock_run.assert_called_with(
-        ["ssh", "--ssh", "opt", "user@localhost", "--", "test", "--with", "flags"],
+        ["ssh", "--ssh", "opt", "user@localhost", "--", "test --with 'some flags'"],
         check=True,
         text=True,
         errors="surrogateescape",
@@ -67,14 +67,7 @@ def test_run(mock_run: Any) -> None:
             "opt",
             "user@localhost",
             "--",
-            "sudo",
-            "--prompt=",
-            "--stdin",
-            "env",
-            "FOO=bar",
-            "test",
-            "--with",
-            "flags",
+            "sudo --prompt= --stdin env FOO=bar test --with flags",
         ],
         check=True,
         env=None,
