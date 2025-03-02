From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] maintainers/scripts/update: Mark queue jobs as done
Date: Sun, 02 Mar 2025 22:04:32 +0000
Message-ID: <386490.patch.e3772a9bcbad@nixpkgs.nixlore.dev>
In-Reply-To: <386490@nixpkgs.nixlore.dev>
References: <386490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386490/commits/e3772a9bcbad487151a8116d8996437c7c54a91a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is only relevant if we were to `join` the queue itself but it is a good practice anyway.
https://docs.python.org/3/library/asyncio-queue.html#asyncio.Queue.task_done
---
 maintainers/scripts/update.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index 6111875c9fee..40fe70fb4c56 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -242,6 +242,8 @@ async def updater(
 
         await run_update_script(nixpkgs_root, merge_lock, temp_dir, package, keep_going)
 
+        packages_to_update.task_done()
+
 
 async def start_updates(
     max_workers: int,
