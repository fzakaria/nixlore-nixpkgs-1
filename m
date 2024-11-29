From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/41] nixos-rebuild-ng: fix cleanup_ssh
Date: Fri, 29 Nov 2024 20:14:08 +0000
Message-ID: <360215.patch.776c21be0fc8@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/776c21be0fc89962e04a0b44dd65ec2ef6d5adc5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/process.py              |  4 +++-
 .../src/tests/test_process.py                 | 24 ++++++++++++++++++-
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 6fa5be980c16..1c118d48b850 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -69,7 +69,9 @@ class RunKwargs(TypedDict, total=False):
 def cleanup_ssh(tmp_dir: Path) -> None:
     "Close SSH ControlMaster connection."
     for ctrl in tmp_dir.glob("ssh-*"):
-        subprocess.run(["ssh", "-o", f"ControlPath={ctrl}", "exit"], check=False)
+        subprocess.run(
+            ["ssh", "-o", f"ControlPath={ctrl}", "-O", "exit", "dummyhost"], check=False
+        )
 
 
 def run_wrapper(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index 57d3865bcef4..998ad5dedc83 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -1,6 +1,6 @@
 from pathlib import Path
 from typing import Any
-from unittest.mock import patch
+from unittest.mock import call, patch
 
 import nixos_rebuild.models as m
 import nixos_rebuild.process as p
@@ -8,6 +8,28 @@ import nixos_rebuild.process as p
 from .helpers import get_qualified_name
 
 
+@patch(get_qualified_name(p.subprocess.run))
+def test_cleanup_ssh(mock_run: Any, tmp_path: Path) -> None:
+    (tmp_path / "ssh-conn").touch()
+
+    p.cleanup_ssh(tmp_path)
+    mock_run.assert_has_calls(
+        [
+            call(
+                [
+                    "ssh",
+                    "-o",
+                    f"ControlPath={tmp_path}/ssh-conn",
+                    "-O",
+                    "exit",
+                    "dummyhost",
+                ],
+                check=False,
+            )
+        ]
+    )
+
+
 @patch(get_qualified_name(p.subprocess.run))
 def test_run(mock_run: Any) -> None:
     p.run_wrapper(["test", "--with", "flags"], check=True)
