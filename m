From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 1.130.3 -> 1.131.2
Date: Tue, 01 Apr 2025 18:00:03 +0000
Message-ID: <395243.patch.29c23a860318@nixpkgs.nixlore.dev>
In-Reply-To: <395243@nixpkgs.nixlore.dev>
References: <395243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395243/commits/29c23a860318513426400097136f8a8dbd6fdc53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:
- https://github.com/immich-app/immich/releases/tag/v1.131.0
- https://github.com/immich-app/immich/releases/tag/v1.131.1
- https://github.com/immich-app/immich/releases/tag/v1.131.2

(cherry picked from commit 324fe50de501579fd80e1d629c67ca6bbcd75ee4)
---
 .../im/immich-machine-learning/package.nix    |  4 ++--
 pkgs/by-name/im/immich/sources.json           | 24 +++++++++----------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index dd9e0670a2b9..05c2c25b93f2 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -61,7 +61,7 @@ python.pkgs.buildPythonApplication rec {
 
   postInstall = ''
     mkdir -p $out/share/immich
-    cp log_conf.json $out/share/immich
+    cp immich_ml/log_conf.json $out/share/immich
 
     cp -r ann $out/${python.sitePackages}/
 
@@ -72,7 +72,7 @@ python.pkgs.buildPythonApplication rec {
       --set-default MACHINE_LEARNING_CACHE_FOLDER /var/cache/immich \
       --set-default IMMICH_HOST "[::]" \
       --set-default IMMICH_PORT 3003 \
-      --add-flags "app.main:app -k app.config.CustomUvicornWorker \
+      --add-flags "immich_ml.main:app -k immich_ml.config.CustomUvicornWorker \
         -w \"\$MACHINE_LEARNING_WORKERS\" \
         -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
         -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\"
diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index e84018224f45..51337c7fcf45 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -1,26 +1,26 @@
 {
-  "version": "1.130.3",
-  "hash": "sha256-qMRX8gwoagZJwhMg/1X+ZItFyC73qxLR8pHujWu1rog=",
+  "version": "1.131.2",
+  "hash": "sha256-E7D6tTA2XJLfKg1qTGG/v5vJsHh2dY5ihhiA0xcf0sA=",
   "components": {
     "cli": {
-      "npmDepsHash": "sha256-l8Aw9V6bwj/kauBmmKGiqytzjGwyXL1qlEg54eQcddQ=",
-      "version": "2.2.57"
+      "npmDepsHash": "sha256-bubJQlsumazercr5W4oUwjEjLrC/odU8r4kcT0BZhcw=",
+      "version": "2.2.60"
     },
     "server": {
-      "npmDepsHash": "sha256-4FiD1+lVqth3MNzityx3oAo/LLXkfTaA57vG4KUhUcM=",
-      "version": "1.130.3"
+      "npmDepsHash": "sha256-nYicKhgbsDyLiWfUGelJ6ZbH1oGeWIPCG/UBmTv5H7A=",
+      "version": "1.131.2"
     },
     "web": {
-      "npmDepsHash": "sha256-nUMXNdEK8Dyai0/NKcXD8bB+aH/ZeiDcQmRKVzo9cqc=",
-      "version": "1.130.3"
+      "npmDepsHash": "sha256-3Dc7U6kq9hUDNfK41hCpUu/al8WJ7p4oaLwyGqu2m2I=",
+      "version": "1.131.2"
     },
     "open-api/typescript-sdk": {
-      "npmDepsHash": "sha256-B8NqGLgmT126Cf0uPx4Eka60i3mNPskvHnfVTEqf0BY=",
-      "version": "1.130.3"
+      "npmDepsHash": "sha256-fsFWhRnwzTwMTrC5WPR2yJ2t8plWb98GO2P5Sm/NwaQ=",
+      "version": "1.131.2"
     },
     "geonames": {
-      "timestamp": "20250325151913",
-      "hash": "sha256-bg+KON+ydWlRJ8MsIL7Ue0c97aqiiItuK8+kFngd6W0="
+      "timestamp": "20250331194635",
+      "hash": "sha256-1YAHhoIH0xJvs9qYNekQF02NQROKlDZTa5bAQlUdE3s="
     }
   }
 }
