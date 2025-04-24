From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitlab: Repair --commit functionality in update.py
Date: Thu, 24 Apr 2025 09:36:37 +0000
Message-ID: <401372.patch.35ae40ca8a17@nixpkgs.nixlore.dev>
In-Reply-To: <401372@nixpkgs.nixlore.dev>
References: <401372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401372/commits/35ae40ca8a170db80538be4106e33bcdd59ca5bf
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages have been moved to `pkgs/by-name` in the meantime. With
this commit it is possible again to automatically commit the changes
after updating with `update.py`.

(cherry picked from commit f80e8ba5d4b8863faaace9d70b51b6e12e4ffcd6)
---
 .../version-management/gitlab/update.py       | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index f10da7686472..974f04cad267 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -375,15 +375,12 @@ def commit_gitlab(old_version: str, new_version: str, new_rev: str) -> None:
         [
             "git",
             "add",
-            "data.json",
-            "rubyEnv",
-            "gitaly",
-            "gitlab-pages",
-            "gitlab-shell",
-            "gitlab-workhorse",
-            "gitlab-elasticsearch-indexer",
+            "pkgs/applications/version-management/gitlab",
+            "pkgs/by-name/gi/gitaly",
+            "pkgs/by-name/gi/gitlab-elasticsearch-indexer",
+            "pkgs/by-name/gi/gitlab-pages",
         ],
-        cwd=GITLAB_DIR,
+        cwd=NIXPKGS_PATH,
     )
     subprocess.run(
         [
@@ -392,13 +389,20 @@ def commit_gitlab(old_version: str, new_version: str, new_rev: str) -> None:
             "--message",
             f"""gitlab: {old_version} -> {new_version}\n\nhttps://gitlab.com/gitlab-org/gitlab/-/blob/{new_rev}/CHANGELOG.md""",
         ],
-        cwd=GITLAB_DIR,
+        cwd=NIXPKGS_PATH,
     )
 
 
 def commit_container_registry(old_version: str, new_version: str) -> None:
     """Commits the gitlab-container-registry changes for you"""
-    subprocess.run(["git", "add", "gitlab-container-registry"], cwd=GITLAB_DIR)
+    subprocess.run(
+        [
+            "git",
+            "add",
+            "pkgs/by-name/gi/gitlab-container-registry"
+        ],
+        cwd=NIXPKGS_PATH,
+    )
     subprocess.run(
         [
             "git",
@@ -406,7 +410,7 @@ def commit_container_registry(old_version: str, new_version: str) -> None:
             "--message",
             f"gitlab-container-registry: {old_version} -> {new_version}\n\nhttps://gitlab.com/gitlab-org/container-registry/-/blob/v{new_version}-gitlab/CHANGELOG.md",
         ],
-        cwd=GITLAB_DIR,
+        cwd=NIXPKGS_PATH,
     )
 
 
