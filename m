From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/tests/mattermost: disable MySQL tests on aarch64
Date: Sun, 26 Jan 2025 00:33:07 +0000
Message-ID: <376838.patch.1f67f0f1c99f@nixpkgs.nixlore.dev>
In-Reply-To: <376838@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838/commits/1f67f0f1c99f4aec5a25665799d6d5deffe1a805
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be some intermittent issue initializing the database on
aarch64. Still test Postgres since it is the default.
---
 nixos/tests/mattermost/default.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/mattermost/default.nix b/nixos/tests/mattermost/default.nix
index 47efc213383d..bfbbf40b3d8d 100644
--- a/nixos/tests/mattermost/default.nix
+++ b/nixos/tests/mattermost/default.nix
@@ -557,18 +557,21 @@ import ../make-test-python.nix (
             shutdown_queue.task_done()
         threading.Thread(target=shutdown_worker, daemon=True).start()
 
-        run_mattermost_tests(
-          shutdown_queue,
-          "${nodes.mysqlMutable.system.build.toplevel}",
-          mysqlMutable,
-          "${nodes.mysqlMostlyMutable.system.build.toplevel}",
-          "${nodes.mysqlMostlyMutable.services.mattermost.pluginsBundle}",
-          mysqlMostlyMutable,
-          "${nodes.mysqlImmutable.system.build.toplevel}",
-          mysqlImmutable,
-          "${nodes.mysqlEnvironmentFile.system.build.toplevel}",
-          mysqlEnvironmentFile
-        )
+        ${pkgs.lib.optionalString pkgs.stdenv.isx86_64 ''
+          # Only run the MySQL tests on x86_64 so we don't have to debug MySQL ARM issues.
+          run_mattermost_tests(
+            shutdown_queue,
+            "${nodes.mysqlMutable.system.build.toplevel}",
+            mysqlMutable,
+            "${nodes.mysqlMostlyMutable.system.build.toplevel}",
+            "${nodes.mysqlMostlyMutable.services.mattermost.pluginsBundle}",
+            mysqlMostlyMutable,
+            "${nodes.mysqlImmutable.system.build.toplevel}",
+            mysqlImmutable,
+            "${nodes.mysqlEnvironmentFile.system.build.toplevel}",
+            mysqlEnvironmentFile
+          )
+        ''}
 
         run_mattermost_tests(
           shutdown_queue,
