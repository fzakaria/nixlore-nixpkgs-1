From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gclient2nix: distinguish between revs and tags
Date: Wed, 04 Jun 2025 17:48:36 +0000
Message-ID: <413993.patch.0ef909c86979@nixpkgs.nixlore.dev>
In-Reply-To: <413993@nixpkgs.nixlore.dev>
References: <413993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413993/commits/0ef909c8697952e682c513eacce5275df99497df
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb8484366bb810b6de0818841bc9cabd5c67ef43)
---
 pkgs/by-name/gc/gclient2nix/gclient2nix.py | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gc/gclient2nix/gclient2nix.py b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
index aeee8239daea..1f0a8081c098 100755
--- a/pkgs/by-name/gc/gclient2nix/gclient2nix.py
+++ b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
@@ -125,7 +125,7 @@ class GitRepo(Repo):
         self.fetcher = "fetchgit"
         self.args = {
             "url": url,
-            "rev": rev,
+            "rev" if re.match(r"[0-9a-f]{40}", rev) else "tag": rev,
         }
 
 
@@ -136,13 +136,14 @@ class GitHubRepo(Repo):
         self.args = {
             "owner": owner,
             "repo": repo,
-            "rev": rev,
+            "rev" if re.match(r"[0-9a-f]{40}", rev) else "tag": rev,
         }
 
     def get_file(self, filepath: str) -> str:
+        rev_or_tag = self.args['rev'] if 'rev' in self.args else f"refs/tags/{self.args['tag']}"
         return (
             urlopen(
-                f"https://raw.githubusercontent.com/{self.args['owner']}/{self.args['repo']}/{self.args['rev']}/{filepath}"
+                f"https://raw.githubusercontent.com/{self.args['owner']}/{self.args['repo']}/{rev_or_tag}/{filepath}"
             )
             .read()
             .decode("utf-8")
@@ -155,7 +156,7 @@ class GitilesRepo(Repo):
         self.fetcher = "fetchFromGitiles"
         self.args = {
             "url": url,
-            "rev": rev,
+            "rev" if re.match(r"[0-9a-f]{40}", rev) else "tag": rev,
         }
 
         # Quirk: Chromium source code exceeds the Hydra output limit
@@ -172,9 +173,10 @@ class GitilesRepo(Repo):
             self.args["postFetch"] += "rm -r $out/media/test/data; "
 
     def get_file(self, filepath: str) -> str:
+        rev_or_tag = self.args['rev'] if 'rev' in self.args else f"refs/tags/{self.args['tag']}"
         return base64.b64decode(
             urlopen(
-                f"{self.args['url']}/+/{self.args['rev']}/{filepath}?format=TEXT"
+                f"{self.args['url']}/+/{rev_or_tag}/{filepath}?format=TEXT"
             ).read()
         ).decode("utf-8")
 
