From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] electron: fix "Incomplete regular expression for hostnames" in update script
Date: Tue, 17 Sep 2024 13:31:36 +0000
Message-ID: <342541.patch.0b3aa5bd5ccd@nixpkgs.nixlore.dev>
In-Reply-To: <342541@nixpkgs.nixlore.dev>
References: <342541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342541/commits/0b3aa5bd5ccde47da9d59fee4b3d2c11fa3137d0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 022306a2bacf..540489cc18e2 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -399,7 +399,7 @@ def repo_from_dep(dep: dict) -> Optional[Repo]:
         if search_object:
             return GitHubRepo(search_object.group(1), search_object.group(2), rev)
 
-        if re.match(r"https://.+.googlesource.com", url):
+        if re.match(r"https://.+\.googlesource.com", url):
             return GitilesRepo(url, rev)
 
         return GitRepo(url, rev)
