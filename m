From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: improve readability of error messages containing Path objects.
Date: Wed, 30 Apr 2025 08:48:30 +0000
Message-ID: <402997.patch.f884275d530d@nixpkgs.nixlore.dev>
In-Reply-To: <402997@nixpkgs.nixlore.dev>
References: <402997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402997/commits/f884275d530de66ffe68a1cd6e0c57608d78c89b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py       | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index de37bd615512..87e3c38e3621 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -6,6 +6,7 @@ import subprocess
 from collections.abc import Sequence
 from dataclasses import dataclass
 from getpass import getpass
+from pathlib import Path
 from typing import Final, Self, TypedDict, Unpack
 
 from . import tmpdir
@@ -82,7 +83,7 @@ atexit.register(cleanup_ssh)
 
 
 def run_wrapper(
-    args: Sequence[str | bytes | os.PathLike[str] | os.PathLike[bytes]],
+    args: Sequence[str | bytes | os.PathLike[str]],
     *,
     check: bool = True,
     extra_env: dict[str, str] | None = None,
@@ -127,10 +128,12 @@ def run_wrapper(
         kwargs,
         extra_env,
     )
+    # This makes error messages more readable by not having Path objects in the error message.
+    stringified_args = [str(arg) if isinstance(arg, Path) else arg for arg in args]
 
     try:
         r = subprocess.run(
-            args,
+            stringified_args,
             check=check,
             env=env,
             input=process_input,
