From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/41] nixos-rebuild-ng: add from_host in nix.copy_closure
Date: Fri, 29 Nov 2024 20:13:56 +0000
Message-ID: <360215.patch.73567536e149@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/73567536e149a08acac4204aceae4ff4843a6037
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             |  4 ++--
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 11 ++++++---
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 23 ++++++++++++++++---
 3 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 90572f51b1db..b53d59f037f7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -210,7 +210,7 @@ def execute(argv: list[str]) -> None:
                         no_out_link=True,
                         **build_flags,
                     )
-                nix.copy_closure(path_to_config, target_host, **copy_flags)
+                nix.copy_closure(path_to_config, target_host, None, **copy_flags)
                 nix.set_profile(profile, path_to_config, target_host, sudo=args.sudo)
             nix.switch_to_configuration(
                 path_to_config,
@@ -253,7 +253,7 @@ def execute(argv: list[str]) -> None:
                 nix.switch_to_configuration(
                     path_to_config,
                     action,
-                    target_host,
+                    target_host=None,
                     sudo=args.sudo,
                     specialisation=args.specialisation,
                 )
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index ab34b0896ffc..3921629edd1e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -27,10 +27,14 @@ logger = logging.getLogger(__name__)
 
 def copy_closure(
     closure: Path,
-    target_host: Remote | None,
+    to_host: Remote | None,
+    from_host: Remote | None = None,
     **copy_flags: Args,
 ) -> None:
-    host = target_host
+    """Copy a nix closure to or from host to localhost.
+
+    Also supports copying a closure from a remote to another remote."""
+    host = to_host or from_host
     if not host:
         return
 
@@ -38,11 +42,12 @@ def copy_closure(
         [
             "nix-copy-closure",
             *dict_to_flags(copy_flags),
-            "--to",
+            "--to" if to_host else "--from",
             host.host,
             closure,
         ],
         extra_env={"NIX_SSHOPTS": " ".join(host.opts)},
+        remote=from_host if to_host else None,
     )
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index e47869867a7e..3d748732775b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -18,11 +18,28 @@ def test_copy_closure(mock_run: Any) -> None:
     n.copy_closure(closure, None)
     mock_run.assert_not_called()
 
-    target_host = m.Remote("user@host", ["--ssh", "opt"], None)
+    target_host = m.Remote("user@target.host", ["--ssh", "target-opt"], None)
+    build_host = m.Remote("user@build.host", ["--ssh", "build-opt"], None)
+
     n.copy_closure(closure, target_host)
     mock_run.assert_called_with(
-        ["nix-copy-closure", "--to", "user@host", closure],
-        extra_env={"NIX_SSHOPTS": "--ssh opt"},
+        ["nix-copy-closure", "--to", "user@target.host", closure],
+        extra_env={"NIX_SSHOPTS": "--ssh target-opt"},
+        remote=None,
+    )
+
+    n.copy_closure(closure, None, build_host)
+    mock_run.assert_called_with(
+        ["nix-copy-closure", "--from", "user@build.host", closure],
+        extra_env={"NIX_SSHOPTS": "--ssh build-opt"},
+        remote=None,
+    )
+
+    n.copy_closure(closure, target_host, build_host)
+    mock_run.assert_called_with(
+        ["nix-copy-closure", "--to", "user@target.host", closure],
+        extra_env={"NIX_SSHOPTS": "--ssh target-opt"},
+        remote=build_host,
     )
 
 
