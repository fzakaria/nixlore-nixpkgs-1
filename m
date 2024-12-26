From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/borgmatic: automatically relax systemd hardening when sudo is required
Date: Thu, 26 Dec 2024 01:13:06 +0000
Message-ID: <368229.patch.d7750936a197@nixpkgs.nixlore.dev>
In-Reply-To: <368229@nixpkgs.nixlore.dev>
References: <368229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368229/commits/d7750936a19782da1a47c2ac70ddb2e38fa5c2f8
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index ced1383193b0..f2f35f97d0dd 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -10,6 +10,10 @@ let
 
   postgresql = config.services.postgresql.package;
   mysql = config.services.mysql.package;
+  requireSudo =
+    s:
+    s ? postgresql_databases
+    && lib.any (d: d ? username && !(d ? password) && !(d ? pg_dump_command)) s.postgresql_databases;
   addRequiredBinaries =
     s:
     s
@@ -17,7 +21,7 @@ let
       postgresql_databases = map (
         d:
         let
-          as_user = if d ? username then "${pkgs.sudo}/bin/sudo -u ${d.username} " else "";
+          as_user = if d ? username && !(d ? password) then "${pkgs.sudo}/bin/sudo -u ${d.username} " else "";
         in
         {
           pg_dump_command =
@@ -113,6 +117,9 @@ let
     };
 
   cfgfile = settingsFormat.generate "config.yaml" (addRequiredBinaries cfg.settings);
+
+  anycfgRequiresSudo =
+    requireSudo cfg.settings || lib.any requireSudo (lib.attrValues cfg.configurations);
 in
 {
   options.services.borgmatic = {
@@ -173,6 +180,10 @@ in
 
       systemd.packages = [ pkgs.borgmatic ];
       systemd.services.borgmatic.path = [ pkgs.coreutils ];
+      systemd.services.borgmatic.serviceConfig = lib.optionalAttrs anycfgRequiresSudo {
+        NoNewPrivileges = false;
+        CapabilityBoundingSet = "CAP_DAC_READ_SEARCH CAP_NET_RAW CAP_SETUID CAP_SETGID";
+      };
 
       # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
       systemd.timers.borgmatic.wantedBy = [ "timers.target" ];
