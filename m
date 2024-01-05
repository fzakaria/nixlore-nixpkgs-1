From: "Michael Wiederhold" <michael.wiederhold@inform-software.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/vaultwarden: fix backupDir assertion and clarify message
Date: Fri, 05 Jan 2024 16:04:40 +0000
Message-ID: <278948.patch.a65d88feee3c@nixpkgs.nixlore.dev>
In-Reply-To: <278948@nixpkgs.nixlore.dev>
References: <278948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278948/commits/a65d88feee3cd7041fae03a3bb62a211fb5a70cc
X-GitHub-Login: drgif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original assertion logic was accidentally flipped and the error message was not that specific
---
 .../services/security/vaultwarden/default.nix        |  4 ++--
 nixos/tests/vaultwarden.nix                          | 12 ++++++++----
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 285dbc5d7046..29480b653fe6 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -207,8 +207,8 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.backupDir != null -> cfg.dbBackend == "sqlite";
-        message = "Backups for database backends other than sqlite will need customization";
+        assertion = cfg.backupDir == null -> cfg.dbBackend == "sqlite";
+        message = "Backups for database backends other than sqlite need backupDir to be set";
       }
       {
         assertion = cfg.backupDir != null -> !(lib.hasPrefix dataDir cfg.backupDir);
diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index c656e9ef1a06..04d8f1d686ca 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -115,7 +115,10 @@ let
                       package = pkgs.mariadb;
                     };
 
-                    services.vaultwarden.config.databaseUrl = "mysql://bitwardenuser:${dbPassword}@localhost/bitwarden";
+                    services.vaultwarden = {
+                      backupDir = "/srv/backups/vaultwarden";
+                      config.databaseUrl = "mysql://bitwardenuser:${dbPassword}@localhost/bitwarden";
+                    };
 
                     systemd.services.vaultwarden.after = [ "mysql.service" ];
                   };
@@ -132,14 +135,15 @@ let
                       ];
                     };
 
-                    services.vaultwarden.config.databaseUrl = "postgresql:///vaultwarden?host=/run/postgresql";
+                    services.vaultwarden = {
+                      backupDir = "/srv/backups/vaultwarden";
+                      config.databaseUrl = "postgresql:///vaultwarden?host=/run/postgresql";
+                    };
 
                     systemd.services.vaultwarden.after = [ "postgresql.service" ];
                   };
 
                   sqlite = {
-                    services.vaultwarden.backupDir = "/srv/backups/vaultwarden";
-
                     environment.systemPackages = [ pkgs.sqlite ];
                   };
                 }
