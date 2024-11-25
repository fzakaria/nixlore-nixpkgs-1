From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] nixos-rebuild-ng: cleanup SSH ControlMaster at exit
Date: Mon, 25 Nov 2024 20:09:58 +0000
Message-ID: <359097.patch.e37e7e348dc1@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097/commits/e37e7e348dc192f73b375b31d7dbdb033ec7905e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py      | 4 +++-
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py       | 7 +++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index f318f5bc918a..081c179ad970 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -1,4 +1,5 @@
 import argparse
+import atexit
 import json
 import os
 import sys
@@ -22,7 +23,7 @@ from .nix import (
     switch_to_configuration,
     upgrade_channels,
 )
-from .process import Remote
+from .process import Remote, cleanup_ssh
 from .utils import flags_to_dict, info
 
 VERBOSE = 0
@@ -176,6 +177,7 @@ def execute(argv: list[str]) -> None:
     # Will be cleaned up on exit automatically.
     tmpdir = TemporaryDirectory(prefix="nixos-rebuild.")
     tmpdir_path = Path(tmpdir.name)
+    atexit.register(cleanup_ssh, tmpdir_path)
 
     profile = Profile.from_name(args.profile_name)
     target_host = Remote.from_arg(args.target_host, not args.no_ssh_tty, tmpdir_path)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 68383a81fef7..cfa1b07ea823 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -26,6 +26,7 @@ class Remote:
     def from_arg(cls, host: str | None, tty: bool | None, tmp_dir: Path) -> Self | None:
         if host:
             opts = os.getenv("NIX_SSHOPTS", "").split() + [
+                # SSH ControlMaster flags, allow for faster re-connection
                 "-o",
                 "ControlMaster=auto",
                 "-o",
@@ -38,6 +39,12 @@ class Remote:
             return None
 
 
+def cleanup_ssh(tmp_dir: Path) -> None:
+    "Close SSH ControlMaster connection."
+    for ctrl in tmp_dir.glob("ssh-*"):
+        subprocess.run(["ssh", "-o", f"ControlPath={ctrl}", "exit"], check=False)
+
+
 def run_wrapper(
     args: Sequence[str | bytes | os.PathLike[str] | os.PathLike[bytes]],
     *,
