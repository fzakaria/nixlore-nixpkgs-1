From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] maintainers/scripts/update: Fix update_info type
Date: Sun, 02 Mar 2025 22:04:31 +0000
Message-ID: <386490.patch.fdea10b43381@nixpkgs.nixlore.dev>
In-Reply-To: <386490@nixpkgs.nixlore.dev>
References: <386490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386490/commits/fdea10b43381f16701fd18863e992494559e2de6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was revealed when we added return type to `check_subprocess_output`.
---
 maintainers/scripts/update.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index f71ad25afb3a..6111875c9fee 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -152,7 +152,7 @@ async def commit_changes(
 async def check_changes(
     package: dict,
     worktree: str,
-    update_info: str,
+    update_info: bytes,
 ) -> list[dict]:
     if "commit" in package["supportedFeatures"]:
         changes = json.loads(update_info)
@@ -208,7 +208,7 @@ async def check_changes(
 async def merge_changes(
     merge_lock: asyncio.Lock,
     package: dict,
-    update_info: str,
+    update_info: bytes,
     temp_dir: tuple[str, str] | None,
 ) -> None:
     if temp_dir is not None:
