From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Wed, 05 Mar 2025 17:02:30 +0000
Message-ID: <387336.patch.7143119e504c@nixpkgs.nixlore.dev>
In-Reply-To: <387336@nixpkgs.nixlore.dev>
References: <387336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387336/commits/7143119e504c06f8c125ceacd374273bc414c60a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/osquery: Update tests with option changes

(cherry picked from commit 29b42bd7310ff6a7f33bdd98944dfcf52fa7b0cc)
---
 nixos/modules/services/monitoring/osquery.nix | 16 ++++++++--------
 nixos/tests/osquery.nix                       |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
index ad49d9e24fb7..7cfdbfc0cccb 100644
--- a/nixos/modules/services/monitoring/osquery.nix
+++ b/nixos/modules/services/monitoring/osquery.nix
@@ -64,17 +64,17 @@ in
         submodule {
           freeformType = attrsOf str;
           options = {
-            database_path = mkOption {
-              default = "/var/lib/osquery/osquery.db";
+            database_path = lib.mkOption {
+              default = "osquery/osquery.db";
               readOnly = true;
-              description = "Path used for the database file.";
-              type = path;
+              description = "Path used for the database file, relative to /var/lib/.";
+              type = nonEmptyStr;
             };
-            logger_path = mkOption {
-              default = "/var/log/osquery";
+            logger_path = lib.mkOption {
+              default = "osquery";
               readOnly = true;
-              description = "Base directory used for logging.";
-              type = path;
+              description = "Base directory used for logging, relative to /var/log/.";
+              type = nonEmptyStr;
             };
             pidfile = mkOption {
               default = "/run/osquery/osqueryd.pid";
diff --git a/nixos/tests/osquery.nix b/nixos/tests/osquery.nix
index 5faf2f343740..0943284d7854 100644
--- a/nixos/tests/osquery.nix
+++ b/nixos/tests/osquery.nix
@@ -53,7 +53,7 @@ import ./make-test-python.nix (
         machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"nullvalue\";' | osqueryi | tee /dev/console | grep -q ${nullvalue}")
 
         # Module creates directories for default database_path and pidfile flag values.
-        machine.succeed("test -d $(dirname ${cfg.flags.database_path})")
+        machine.succeed("test -d $(dirname /var/lib/${cfg.flags.database_path})")
         machine.succeed("test -d $(dirname ${cfg.flags.pidfile})")
       '';
   }
