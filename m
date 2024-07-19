From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] update kavita
Date: Fri, 19 Jul 2024 16:06:46 +0000
Message-ID: <328472.patch.efdb2130e39d@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/efdb2130e39d9e510bd09af6c5e7d14702f84ab9
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kavita.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index fe22d28af5d0..8d2f1791478c 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -1,9 +1,8 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 let
   cfg = config.services.kavita;
   settingsFormat = pkgs.formats.json { };
-  appsettings = settingsFormat.generate "appsettings.json" ({ TokenKey = "@TOKEN@"; } // cfg.settings);
 in
 {
   imports = [
@@ -34,7 +33,7 @@ in
     tokenKeyFile = lib.mkOption {
       type = lib.types.path;
       description = ''
-        A file containing the TokenKey, a secret with at 512+ bits.
+        A secret with at least 512 bits.
         It can be generated with `head -c 64 /dev/urandom | base64 --wrap=0`.
       '';
     };
@@ -71,15 +70,13 @@ in
       description = "Kavita";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      preStart = ''
-        install -m600 ${appsettings} ${lib.escapeShellArg cfg.dataDir}/config/appsettings.json
-        ${pkgs.replace-secret}/bin/replace-secret '@TOKEN@' \
-          ''${CREDENTIALS_DIRECTORY}/token \
-          '${cfg.dataDir}/config/appsettings.json'
-      '';
+      preStart = utils.genConfigOutOfBand {
+        config = { TokenKey._secret = cfg.tokenKeyFile; } // cfg.settings;
+        configLocation = "${lib.escapeShellArg cfg.dataDir}/config/appsettings.json";
+        generator = utils.genConfigOutOfBandFormatAdapter settingsFormat;
+      };
       serviceConfig = {
         WorkingDirectory = cfg.dataDir;
-        LoadCredential = [ "token:${cfg.tokenKeyFile}" ];
         ExecStart = lib.getExe cfg.package;
         Restart = "always";
         User = cfg.user;
