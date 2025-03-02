From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] maintainers/scripts/update: Add missing type hints
Date: Sun, 02 Mar 2025 22:04:30 +0000
Message-ID: <386490.patch.76f44542a82c@nixpkgs.nixlore.dev>
In-Reply-To: <386490@nixpkgs.nixlore.dev>
References: <386490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386490/commits/76f44542a82ceb22da72c7a320e600ddf04451bf
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update.py | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index f885d9694a22..f71ad25afb3a 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -1,4 +1,4 @@
-from typing import Generator
+from typing import Any, Generator
 import argparse
 import asyncio
 import contextlib
@@ -19,11 +19,11 @@ class UpdateFailedException(Exception):
     pass
 
 
-def eprint(*args, **kwargs):
+def eprint(*args: Any, **kwargs: Any) -> None:
     print(*args, file=sys.stderr, **kwargs)
 
 
-async def check_subprocess_output(*args, **kwargs):
+async def check_subprocess_output(*args: str, **kwargs: Any) -> bytes:
     """
     Emulate check and capture_output arguments of subprocess.run function.
     """
@@ -48,7 +48,7 @@ async def run_update_script(
     temp_dir: tuple[str, str] | None,
     package: dict,
     keep_going: bool,
-):
+) -> None:
     worktree: str | None = None
 
     update_script_command = package["updateScript"]
@@ -153,7 +153,7 @@ async def check_changes(
     package: dict,
     worktree: str,
     update_info: str,
-):
+) -> list[dict]:
     if "commit" in package["supportedFeatures"]:
         changes = json.loads(update_info)
     else:
@@ -230,7 +230,7 @@ async def updater(
     packages_to_update: asyncio.Queue[dict | None],
     keep_going: bool,
     commit: bool,
-):
+) -> None:
     while True:
         package = await packages_to_update.get()
         if package is None:
@@ -248,7 +248,7 @@ async def start_updates(
     keep_going: bool,
     commit: bool,
     packages: list[dict],
-):
+) -> None:
     merge_lock = asyncio.Lock()
     packages_to_update: asyncio.Queue[dict | None] = asyncio.Queue()
 
