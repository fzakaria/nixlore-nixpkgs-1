From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 1.121.0 -> 1.122.1
Date: Mon, 09 Dec 2024 10:52:11 +0000
Message-ID: <363532.patch.0a40e566b103@nixpkgs.nixlore.dev>
In-Reply-To: <363532@nixpkgs.nixlore.dev>
References: <363532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363532/commits/0a40e566b1038692073964e82d33ac4ad2723340
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/immich-app/immich/releases/tag/v1.122.0
https://github.com/immich-app/immich/releases/tag/v1.122.1
(cherry picked from commit 2c8a792facf48253c26838dc98faeed66291ec2e)
---
 nixos/tests/web-apps/immich.nix     |  2 +-
 pkgs/by-name/im/immich/package.nix  |  2 +-
 pkgs/by-name/im/immich/sources.json | 20 ++++++++++----------
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 94a63fbfb9c1..089037ad837c 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -53,7 +53,7 @@ import ../make-test-python.nix (
       res = machine.succeed("""
         curl -f -H 'Cookie: immich_access_token=%s' http://localhost:2283/api/jobs
       """ % token)
-      assert json.loads(res)["backupDatabase"]["jobCounts"]["active"] == 1
+      assert sum(json.loads(res)["backupDatabase"]["jobCounts"].values()) >= 1
       machine.wait_until_succeeds("ls /var/lib/immich/backups/*.sql.gz")
     '';
   }
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index dc0b2aa4d296..3d8c2591bc5d 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -160,7 +160,7 @@ buildNpmPackage' {
     python3
     makeWrapper
     glib
-    node-gyp
+    node-gyp # for building node_modules/sharp from source
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index ae1b7e68e009..f79a56726d0a 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,22 +1,22 @@
 {
-  "version": "1.121.0",
-  "hash": "sha256-3Rk/0LtbRIrtnPBhG6TzYFcPlZqlkZoyO01jIL4gzC8=",
+  "version": "1.122.1",
+  "hash": "sha256-wpqmaMT2yIlwihUB3q8TKCrhhikf09pNJQJ9HsloHR4=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-LsStgf6iJMpqCYZoZoP7cNnHbuzawTQ02wvJ5q/2RyU=",
-      "version": "2.2.32"
+      "npmDepsHash": "sha256-a6BK3A9Qlm0ygTRXSgqwzLv/KGyKFdeDfvSraayRC2U=",
+      "version": "2.2.34"
     },
     "server": {
-      "npmDepsHash": "sha256-9xyl+8YItzHSHcgUi1X9MwNtmZpdDGtg4DUa2YZv08I=",
-      "version": "1.121.0"
+      "npmDepsHash": "sha256-dTKtuMhO1K/inQZFLCGxg6VlBDPC35x+AEMFLR3kH9w=",
+      "version": "1.122.1"
     },
     "web": {
-      "npmDepsHash": "sha256-vHmiNWVLl4len6SnJ/NmiRVLLc4uUUWF/25LiOMnvf0=",
-      "version": "1.121.0"
+      "npmDepsHash": "sha256-YKEbylbrsrjnUKDBSOZLz8iZWpcKfQtyRxrKG0TR4y0=",
+      "version": "1.122.1"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-jiwUoWrMH/mDO+GPi13Q+Z87NAtDx95h6igI0NuPhnc=",
-      "version": "1.121.0"
+      "npmDepsHash": "sha256-ou/o1NNpA3rOZTBwxXDmegUelC6praXB1muiu391BzM=",
+      "version": "1.122.1"
     }
   }
 }
