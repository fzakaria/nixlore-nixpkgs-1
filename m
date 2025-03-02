From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] maintainers/scripts/update: Prepare for ordered updates
Date: Sun, 02 Mar 2025 22:04:36 +0000
Message-ID: <386490.patch.1d2c1810eb0e@nixpkgs.nixlore.dev>
In-Reply-To: <386490@nixpkgs.nixlore.dev>
References: <386490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386490/commits/1d2c1810eb0e2c72fabf3c239ee9b0576faaac17
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just minor refactorings:

- Extract `updater_tasks` into a variable.
- Make `main` itself async.
---
 maintainers/scripts/update.py | 50 +++++++++++++++++++----------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index 36a6c7218896..62c2fb961f12 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -289,34 +289,36 @@ async def start_updates(
 
         # Prepare updater workers for each temp_dir directory.
         # At most `num_workers` instances of `run_update_script` will be running at one time.
-        updaters = asyncio.gather(
-            *[
-                updater(
-                    nixpkgs_root,
-                    temp_dir,
-                    merge_lock,
-                    packages_to_update,
-                    keep_going,
-                    commit,
-                )
-                for temp_dir in temp_dirs
-            ]
+        updater_tasks = [
+            updater(
+                nixpkgs_root,
+                temp_dir,
+                merge_lock,
+                packages_to_update,
+                keep_going,
+                commit,
+            )
+            for temp_dir in temp_dirs
+        ]
+
+        tasks = asyncio.gather(
+            *updater_tasks,
         )
 
         try:
             # Start updater workers.
-            await updaters
+            await tasks
         except asyncio.exceptions.CancelledError:
             # When one worker is cancelled, cancel the others too.
-            updaters.cancel()
+            tasks.cancel()
         except UpdateFailedException as e:
             # When one worker fails, cancel the others, as this exception is only thrown when keep_going is false.
-            updaters.cancel()
+            tasks.cancel()
             eprint(e)
             sys.exit(1)
 
 
-def main(
+async def main(
     max_workers: int,
     keep_going: bool,
     commit: bool,
@@ -338,7 +340,7 @@ def main(
         eprint()
         eprint("Running update for:")
 
-        asyncio.run(start_updates(max_workers, keep_going, commit, packages))
+        await start_updates(max_workers, keep_going, commit, packages)
 
         eprint()
         eprint("Packages updated!")
@@ -388,12 +390,14 @@ if __name__ == "__main__":
     args = parser.parse_args()
 
     try:
-        main(
-            args.max_workers,
-            args.keep_going,
-            args.commit,
-            args.packages,
-            args.skip_prompt,
+        asyncio.run(
+            main(
+                args.max_workers,
+                args.keep_going,
+                args.commit,
+                args.packages,
+                args.skip_prompt,
+            )
         )
     except KeyboardInterrupt as e:
         # Let’s cancel outside of the main loop too.
