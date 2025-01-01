From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Wed, 01 Jan 2025 16:57:41 +0000
Message-ID: <370003.patch.29b42bd7310f@nixpkgs.nixlore.dev>
In-Reply-To: <370003@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003/commits/29b42bd7310ff6a7f33bdd98944dfcf52fa7b0cc
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/osquery: Update tests with option changes
---
 nixos/modules/services/monitoring/osquery.nix | 12 ++++++------
 nixos/tests/osquery.nix                       |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
index fbe6f45b9d8e..2b14c2dd89fb 100644
--- a/nixos/modules/services/monitoring/osquery.nix
+++ b/nixos/modules/services/monitoring/osquery.nix
@@ -63,16 +63,16 @@ in
           freeformType = attrsOf str;
           options = {
             database_path = lib.mkOption {
-              default = "/var/lib/osquery/osquery.db";
+              default = "osquery/osquery.db";
               readOnly = true;
-              description = "Path used for the database file.";
-              type = path;
+              description = "Path used for the database file, relative to /var/lib/.";
+              type = nonEmptyStr;
             };
             logger_path = lib.mkOption {
-              default = "/var/log/osquery";
+              default = "osquery";
               readOnly = true;
-              description = "Base directory used for logging.";
-              type = path;
+              description = "Base directory used for logging, relative to /var/log/.";
+              type = nonEmptyStr;
             };
             pidfile = lib.mkOption {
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
