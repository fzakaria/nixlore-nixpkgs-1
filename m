From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/update: Capture stdout in failure logs
Date: Wed, 12 Mar 2025 19:50:42 +0000
Message-ID: <389336.patch.e677a7cebe48@nixpkgs.nixlore.dev>
In-Reply-To: <389336@nixpkgs.nixlore.dev>
References: <389336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389336/commits/e677a7cebe48dc533a6ed5d61d97d2bfc85d9070
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For update scripts we pipe stderr to stdout, since this appears to be
simpler than vice-versa.  CalledProcessError now includes stdout.

merge_changes is moved out of the try: block.  This will result in a
behaviour change.  Errors in merging will end ignore keep-going, and
errors will bypass the update-script log handling.
---
 maintainers/scripts/update.py | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index cfa051087ae5..b85b31ba23da 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -17,6 +17,7 @@ Order = Literal["arbitrary", "reverse-topological", "topological"]
 
 class CalledProcessError(Exception):
     process: asyncio.subprocess.Process
+    stdout: bytes | None
     stderr: bytes | None
 
 
@@ -40,6 +41,7 @@ async def check_subprocess_output(*args: str, **kwargs: Any) -> bytes:
     if process.returncode != 0:
         error = CalledProcessError()
         error.process = process
+        error.stdout = stdout
         error.stderr = stderr
 
         raise error
@@ -228,24 +230,23 @@ async def run_update_script(
             f"UPDATE_NIX_ATTR_PATH={package['attrPath']}",
             *update_script_command,
             stdout=asyncio.subprocess.PIPE,
-            stderr=asyncio.subprocess.PIPE,
+            stderr=asyncio.subprocess.STDOUT,
             cwd=worktree,
         )
-        await merge_changes(merge_lock, package, update_info, temp_dir)
     except KeyboardInterrupt as e:
         eprint("Cancelling…")
         raise asyncio.exceptions.CancelledError()
     except CalledProcessError as e:
         eprint(f" - {package['name']}: ERROR")
-        if e.stderr is not None:
+        if e.stdout is not None:
             eprint()
             eprint(
                 f"--- SHOWING ERROR LOG FOR {package['name']} ----------------------"
             )
             eprint()
-            eprint(e.stderr.decode("utf-8"))
+            eprint(e.stdout.decode("utf-8"))
             with open(f"{package['pname']}.log", "wb") as logfile:
-                logfile.write(e.stderr)
+                logfile.write(e.stdout)
             eprint()
             eprint(
                 f"--- SHOWING ERROR LOG FOR {package['name']} ----------------------"
@@ -255,6 +256,8 @@ async def run_update_script(
             raise UpdateFailedException(
                 f"The update script for {package['name']} failed with exit code {e.process.returncode}"
             )
+    else:
+        await merge_changes(merge_lock, package, update_info, temp_dir)
 
 
 @contextlib.contextmanager
