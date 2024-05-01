From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] more changes for the service
Date: Wed, 01 May 2024 02:57:02 +0000
Message-ID: <308151.patch.60ac481bf8d5@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151/commits/60ac481bf8d53383f894353474477d924d234382
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/collabora.nix | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/collabora.nix b/nixos/modules/services/web-apps/collabora.nix
index f7ad3a3a0c5a..4708d823d27d 100644
--- a/nixos/modules/services/web-apps/collabora.nix
+++ b/nixos/modules/services/web-apps/collabora.nix
@@ -5,7 +5,7 @@
   ...
 }: let
   cfg = config.services.collabora;
-  config_file = "/etc//collabora/coolwsd.xml";
+  config_file = "/etc/collabora/coolwsd.xml";
   url = "http://${cfg.host}:${builtins.toString cfg.port}";
   inherit (lib) mkOption mkEnableOption mkIf types;
 in {
@@ -40,6 +40,14 @@ in {
       description = "Data directory for the collabora instance";
       default = "/var/lib/collabora";
     };
+    extraCLIArgs = mkOption {
+      type = types.listOf types.str;
+      description = "Extra CLI arguments when starting the collabora instance";
+      default = [];
+      example = lib.literalExpression ''
+        [ "-o:ssl.enable=false" "--o:ssl.termination=true"]
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -94,29 +102,35 @@ in {
       path = [pkgs.cpio pkgs.coreutils pkgs.libreoffice-collabora-unwrapped];
       script = ''
         mkdir -p ${cfg.dataDir}/jail
-        if ! test -f "${cfg.dataDir}/template/.${cfg.package.version}"; then
-          if test -d "${cfg.dataDir}/template"; then
-            rm -rf ${cfg.dataDir}/template
-          fi
-          ${cfg.package}/bin/coolwsd-systemplate-setup "${cfg.dataDir}/template" "${pkgs.libreoffice-collabora-unwrapped}"
-          touch ${cfg.dataDir}/template/.${cfg.package.version}
-        fi
-
+        #if ! test -f "${cfg.dataDir}/template/.${cfg.package.version}"; then
+        #  if test -d "${cfg.dataDir}/template"; then
+        #    rm -rf ${cfg.dataDir}/template
+        #  fi
+        #  ${cfg.package}/bin/coolwsd-systemplate-setup "${cfg.dataDir}/template" "${pkgs.libreoffice-collabora-unwrapped}"
+        #  touch ${cfg.dataDir}/template/.${cfg.package.version}
+        #fi
         if ! test -f ${config_file}; then
-          cp ${cfg.package}/share/coolwsd/coolwsd.xml ${config_file}
+          cp ${cfg.package}/etc/coolwsd/coolwsd.xml ${config_file}
         fi
 
         ${cfg.package}/bin/coolwsd --unattended \
+          ${lib.concatStringsSep " " cfg.extraCLIArgs} \
           --port=${builtins.toString cfg.port} \
-          "--config-file=path=${config_file}" \
+          "--config-file=${config_file}" \
           "--o:file_server_root_path=${cfg.package}/share/coolwsd" \
-          "--o:sys_template_path=${cfg.dataDir}/template" \
+          --disable-cool-user-checking \
           "--o:child_root_path=${cfg.dataDir}/jail"
+
+          #"--o:sys_template_path=${cfg.dataDir}/template" \
+
       '';
+      environment = {HOME = "/var/lib/collabora";};
       serviceConfig = {
         DynamicUser = true;
-        RuntimeDirectory = "collabora";
+        ConfigurationDirectory = "collabora";
         StateDirectory = "collabora";
+        WorkingDirectory = "/var/lib/collabora";
+        CapabilityBoundingSet = ["CAP_FOWNER" "CAP_MKNOD" "CAP_SYS_CHROOT"];
       };
     };
   };
