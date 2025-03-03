From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postgresql-backup: add backupAllExcept option
Date: Mon, 03 Mar 2025 23:44:12 +0000
Message-ID: <386876.patch.5b540189ed1d@nixpkgs.nixlore.dev>
In-Reply-To: <386876@nixpkgs.nixlore.dev>
References: <386876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386876/commits/5b540189ed1d768e85f68c2303ae0851e5bcc0c8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/backup/postgresql-backup.nix     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index 78821ced096e..54fdb5e324e8 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -104,6 +104,13 @@ in
         '';
       };
 
+      backupAllExcept = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [ "lossy" ];
+        description = "Whether to backup all databases defined in `services.postgresqlBackup.databases` except the ones listed here.";
+      };
+
       databases = lib.mkOption {
         default = [ ];
         type = lib.types.listOf lib.types.str;
@@ -161,6 +168,14 @@ in
         assertion = cfg.backupAll -> cfg.databases == [ ];
         message = "config.services.postgresqlBackup.backupAll cannot be used together with config.services.postgresqlBackup.databases";
       }
+      {
+        assertion = cfg.backupAllExcept != [ ] -> cfg.databases == [ ];
+        message = "services.postgresqlBackup.backupAllExcept cannot be used together with services.postgresqlBackup.databases";
+      }
+      {
+        assertion = cfg.backupAllExcept != [ ] -> !cfg.backupAll;
+        message = "services.postgresqlBackup.backupAllExcept cannot be used together with services.postgresqlBackup.backupAll";
+      }
       {
         assertion =
           cfg.compression == "none"
@@ -170,6 +185,10 @@ in
       }
     ];
 
+    services.postgresqlBackup.databases = lib.mkIf (cfg.backupAllExcept != [ ]) (
+      lib.filter (db: lib.any (x: db != x) cfg.backupAllExcept) config.services.postgresql.databases
+    );
+
     systemd.tmpfiles.rules = [
       "d '${cfg.location}' 0700 postgres - - -"
     ];
