From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] nixos/crowdsec: fix typos and enhanced setup script generation
Date: Thu, 06 Mar 2025 15:40:27 +0000
Message-ID: <387625.patch.7564866e9f1e@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625/commits/7564866e9f1e10b388d504f577867da8a41395dc
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 245 ++++++++++---------
 1 file changed, 129 insertions(+), 116 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index e57b8b0fb718..b63a1c8d8d14 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -27,7 +27,7 @@ in
 {
 
   options.services.crowdsec = with lib; {
-    enable = mkEnableOption "CrowSec Security Engine";
+    enable = mkEnableOption "CrowdSec Security Engine";
 
     package = mkPackageOption pkgs "crowdsec" { };
 
@@ -78,7 +78,7 @@ in
             type = types.listOf format.type;
             default = [ ];
             description = ''
-              A list of scenarios specifications
+              A list of scenarios specifications.
               See <https://docs.crowdsec.net/docs/scenarios/intro> for details.
             '';
             example = [
@@ -171,7 +171,7 @@ in
                       whitelist = {
                         reason = "Don't ban me";
                         expression = [
-                          "evt.Enriched.reverse_dns endsWith '.asnieres.rev.numericable.fr.'"
+                          "evt.Enriched.reverse_dns endsWith '.local.'"
                         ];
                       };
                     }
@@ -201,7 +201,7 @@ in
           notifications = mkOption {
             type = types.listOf format.type;
             description = ''
-              A list of notifications to enable and use in your profiles. Note that for now, only the plugins shipped by default with Crowdsec are supported. See <https://docs.crowdsec.net/docs/notification_plugins/intro> for details.
+              A list of notifications to enable and use in your profiles. Note that for now, only the plugins shipped by default with CrowdSec are supported. See <https://docs.crowdsec.net/docs/notification_plugins/intro> for details.
             '';
             example = [
               {
@@ -297,42 +297,42 @@ in
           collections = mkOption {
             type = types.listOf types.str;
             default = [ ];
-            description = ''List of hub collections to install'';
+            description = "List of hub collections to install";
             example = [ "crowdsecurity/linux" ];
           };
 
           scenarios = mkOption {
             type = types.listOf types.str;
             default = [ ];
-            description = ''List of hub scenarios to install'';
-            example = [ "LePresidente/authelia-bf" ];
+            description = "List of hub scenarios to install";
+            example = [ "crowdsecurity/ssh-bf" ];
           };
 
           parsers = mkOption {
             type = types.listOf types.str;
             default = [ ];
-            description = ''List of hub parsers to install'';
-            example = [ "LePresidente/adguardhome-logs" ];
+            description = "List of hub parsers to install";
+            example = [ "crowdsecurity/sshd-logs" ];
           };
 
           postOverflows = mkOption {
             type = types.listOf types.str;
             default = [ ];
-            description = ''List of hub postoverflows to install'';
+            description = "List of hub postoverflows to install";
             example = [ "crowdsecurity/auditd-nix-wrappers-whitelist-process" ];
           };
 
           appSecConfigs = mkOption {
             type = types.listOf types.str;
             default = [ ];
-            description = ''List of hub appsec configurations to install'';
+            description = "List of hub appsec configurations to install";
             example = [ "crowdsecurity/appsec-default" ];
           };
 
           appSecRules = mkOption {
             type = types.listOf types.str;
             default = [ ];
-            description = ''List of hub appsec rules to install'';
+            description = "List of hub appsec rules to install";
             example = [ "crowdsecurity/base-config" ];
           };
         };
@@ -348,7 +348,7 @@ in
         options = {
           general = mkOption {
             description = ''
-              Settings for the main Crowdsec configuration file. Refer to the defaults at
+              Settings for the main CrowdSec configuration file. Refer to the defaults at
               <https://github.com/crowdsecurity/crowdsec/blob/master/config/config.yaml>.
             '';
             type = format.type;
@@ -379,14 +379,14 @@ in
                     cert_path = "example";
                   };
                   description = ''
-                    Attributes inside the local_api_credentials file.
+                    Attributes inside the local_api_credentials file. This is not the most secure way to define settings, as this is put in the Nix store. Use of lapi.credentialsFile is preferred.
                   '';
                 };
                 credentialsFile = mkOption {
                   type = types.nullOr types.path;
                   example = "/run/crowdsec/lapi.yaml";
                   description = ''
-                    The credential file to use. This is preferred instead of putting secrets in the Nix store.
+                    The credential file to use. This is strongly preferred instead of putting secrets in the Nix store.
                   '';
                   default = null;
                 };
@@ -409,14 +409,14 @@ in
                     password = "abcdefghijklmnopqrstuvwxyz";
                   };
                   description = ''
-                    Attributes inside the central_api_credentials.yaml file.
+                    Attributes inside the central_api_credentials.yaml file. This is not the most secure way to define settings, as this is put in the Nix store. Use of capi.credentialsFile is preferred.
                   '';
                 };
                 credentialsFile = mkOption {
                   type = types.nullOr types.path;
                   example = "/run/crowdsec/capi.yaml";
                   description = ''
-                    The credential file to use. This is preferred instead of putting secrets in the Nix store.
+                    The credential file to use. This is strongly preferred instead of putting secrets in the Nix store.
                   '';
                   default = null;
                 };
@@ -435,14 +435,14 @@ in
                   default = null;
                   example = "abcde";
                   description = ''
-                    The console token to enroll to the web console.
+                    The console token to enroll to the web console. This is not the most secure way to define settings, as this is put in the Nix store. Use of console.tokenFile is preferred.
                   '';
                 };
                 tokenFile = mkOption {
                   type = types.nullOr types.path;
                   example = "/run/crowdsec/console_token.yaml";
                   description = ''
-                    The credential file to use. This is preferred instead of putting secrets in the Nix store.
+                    The credential file to use. This is strongly preferred instead of putting secrets in the Nix store.
                   '';
                   default = null;
                 };
@@ -519,7 +519,7 @@ in
         # cscli needs crowdsec on it's path in order to be able to run `cscli explain`
         export PATH=$PATH:${lib.makeBinPath [ pkg ]}
 
-        exec ${pkg}/bin/cscli -c=${configFile} "''${@}"
+        exec ${lib.getExe' pkg "cscli"} -c=${configFile} "''${@}"
       '';
 
       localScenariosMap = (map (format.generate "scenario.yaml") cfg.localConfig.scenarios);
@@ -556,7 +556,7 @@ in
           assertion = lib.trivial.xor (cfg.settings.lapi.credentials != null) (
             cfg.settings.lapi.credentialsFile != null
           );
-          message = "Please specify either cfg.settings.lapi.credentials, or cfg.settings.lapi.credentialsFile, not more, not less.";
+          message = "Please specify either services.crowdsec.settings.lapi.credentialsFile or services.crowdsec.settings.lapi.credentials, not more, not less.";
         }
       ];
 
@@ -565,7 +565,7 @@ in
         ++ (
           if cfg.localConfig.profiles == [ ] then
             [
-              "By not specifying profiles in cfg.localConfig.profiles, Crowdsec will not react to any alert by default"
+              "By not specifying profiles in services.crowdsec.localConfig.profiles, CrowdSec will not react to any alert by default"
             ]
           else
             [ ]
@@ -573,7 +573,7 @@ in
         ++ (
           if cfg.localConfig.acquisitions == [ ] then
             [
-              "By not specifying acquisitions in cfg.localConfig.acquisitions, Crowdsec will not look for any data source"
+              "By not specifying acquisitions in services.crowdsec.localConfig.acquisitions, CrowdSec will not look for any data source"
             ]
           else
             [ ]
@@ -640,7 +640,7 @@ in
       };
 
       systemd.packages = [ pkg ];
-      systemd.timers.crowdsec-update-hub = {
+      systemd.timers.crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
         description = "Update the crowdsec hub index";
         wantedBy = [ "timers.target" ];
         timerConfig = {
@@ -657,36 +657,35 @@ in
         {
           crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
             description = "Update the crowdsec hub index";
-            path = [ cscli ];
-            serviceConfig = with lib; {
+            serviceConfig = {
               Type = "oneshot";
               User = cfg.user;
               Group = cfg.group;
-              LimitNOFILE = mkDefault 65536;
-              CapabilityBoundingSet = mkDefault [ ];
-              NoNewPrivileges = mkDefault true;
-              LockPersonality = mkDefault true;
-              RemoveIPC = mkDefault true;
+              LimitNOFILE = lib.mkDefault 65536;
+              CapabilityBoundingSet = lib.mkDefault [ ];
+              NoNewPrivileges = lib.mkDefault true;
+              LockPersonality = lib.mkDefault true;
+              RemoveIPC = lib.mkDefault true;
               ReadWritePaths = [
                 rootDir
                 confDir
               ];
-              ProtectSystem = mkDefault "strict";
-              PrivateUsers = mkDefault true;
-              ProtectHome = mkDefault true;
-              PrivateTmp = mkDefault true;
-              PrivateDevices = mkDefault true;
-              ProtectHostname = mkDefault true;
-              ProtectKernelTunables = mkDefault true;
-              ProtectKernelModules = mkDefault true;
-              ProtectControlGroups = mkDefault true;
-              ProtectProc = mkDefault "invisible";
-              RestrictNamespaces = mkDefault true;
-              RestrictRealtime = mkDefault true;
-              RestrictSUIDSGID = mkDefault true;
+              ProtectSystem = lib.mkDefault "strict";
+              PrivateUsers = lib.mkDefault true;
+              ProtectHome = lib.mkDefault true;
+              PrivateTmp = lib.mkDefault true;
+              PrivateDevices = lib.mkDefault true;
+              ProtectHostname = lib.mkDefault true;
+              ProtectKernelTunables = lib.mkDefault true;
+              ProtectKernelModules = lib.mkDefault true;
+              ProtectControlGroups = lib.mkDefault true;
+              ProtectProc = lib.mkDefault "invisible";
+              RestrictNamespaces = lib.mkDefault true;
+              RestrictRealtime = lib.mkDefault true;
+              RestrictSUIDSGID = lib.mkDefault true;
               ExecPaths = [ "/nix/store" ];
               NoExecPaths = [ "/" ];
-              ExecStart = "${cscli}/bin/cscli --error hub update";
+              ExecStart = "${lib.getExe cscli} --error hub update";
               ExecStartPost = "systemctl reload crowdsec.service";
             };
           };
@@ -697,89 +696,100 @@ in
             wantedBy = [ "multi-user.target" ];
             after = [ "network-online.target" ];
             wants = [ "network-online.target" ];
-            serviceConfig = with lib; {
+            serviceConfig = {
               User = cfg.user;
               Group = cfg.group;
               Restart = "on-failure";
 
-              LimitNOFILE = mkDefault 65536;
-              CapabilityBoundingSet = mkDefault [ ];
-              NoNewPrivileges = mkDefault true;
-              LockPersonality = mkDefault true;
-              RemoveIPC = mkDefault true;
+              LimitNOFILE = lib.mkDefault 65536;
+              CapabilityBoundingSet = lib.mkDefault [ ];
+              NoNewPrivileges = lib.mkDefault true;
+              LockPersonality = lib.mkDefault true;
+              RemoveIPC = lib.mkDefault true;
               ReadWritePaths = [
                 rootDir
                 confDir
               ];
-              ProtectSystem = mkDefault "strict";
-              PrivateUsers = mkDefault true;
-              ProtectHome = mkDefault true;
-              PrivateTmp = mkDefault true;
-              PrivateDevices = mkDefault true;
-              ProtectHostname = mkDefault true;
-              ProtectKernelTunables = mkDefault true;
-              ProtectKernelModules = mkDefault true;
-              ProtectControlGroups = mkDefault true;
-              ProtectProc = mkDefault "invisible";
-              RestrictNamespaces = mkDefault true;
-              RestrictRealtime = mkDefault true;
-              RestrictSUIDSGID = mkDefault true;
+              ProtectSystem = lib.mkDefault "strict";
+              PrivateUsers = lib.mkDefault true;
+              ProtectHome = lib.mkDefault true;
+              PrivateTmp = lib.mkDefault true;
+              PrivateDevices = lib.mkDefault true;
+              ProtectHostname = lib.mkDefault true;
+              ProtectKernelTunables = lib.mkDefault true;
+              ProtectKernelModules = lib.mkDefault true;
+              ProtectControlGroups = lib.mkDefault true;
+              ProtectProc = lib.mkDefault "invisible";
+              RestrictNamespaces = lib.mkDefault true;
+              RestrictRealtime = lib.mkDefault true;
+              RestrictSUIDSGID = lib.mkDefault true;
               ExecPaths = [ "/nix/store" ];
               NoExecPaths = [ "/" ];
 
-              ExecStart = "${pkg}/bin/crowdsec -c ${configFile}";
+              ExecStart = "${lib.getExe' pkg "crowdsec"} -c ${configFile}";
               ExecStartPre =
                 let
-                  script = pkgs.writeScriptBin "crowdsec-setup" ''
-                    #!${pkgs.runtimeShell}
-                    set -eu
-                    set -o pipefail
-
-                    cscli hub update
-
-                    ${lib.optionalString (cfg.hub.collections != [ ]) ''
-                      cscli collections install ${builtins.concatStringsSep " " cfg.hub.collections}
-                    ''}
-
-                    ${lib.optionalString (cfg.hub.scenarios != [ ]) ''
-                      cscli scenarios install ${builtins.concatStringsSep " " cfg.hub.scenarios}
-                    ''}
-
-                    ${lib.optionalString (cfg.hub.parsers != [ ]) ''
-                      cscli parsers install ${builtins.concatStringsSep " " cfg.hub.parsers}
-                    ''}
-
-                    ${lib.optionalString (cfg.hub.postOverflows != [ ]) ''
-                      cscli postoverflows install ${builtins.concatStringsSep " " cfg.hub.postOverflows}
-                    ''}
-
-                    ${lib.optionalString (cfg.hub.appSecConfigs != [ ]) ''
-                      cscli appsec-configs install ${builtins.concatStringsSep " " cfg.hub.appSecConfigs}
-                    ''}
-
-                    ${lib.optionalString (cfg.hub.appSecRules != [ ]) ''
-                      cscli appsec-rules install ${builtins.concatStringsSep " " cfg.hub.appSecRules}
-                    ''}
-
-                    ${lib.optionalString cfg.settings.general.api.server.enable ''
-                      if [ ! -s "${cfg.settings.general.api.client.credentials_path}" ]; then
-                        cscli machine add "${cfg.name}" --auto
-                      fi
-                    ''}
-
-                    ${lib.optionalString (capiFile != null) ''
-                      if ! grep -q password "${capiFile}" ]; then
-                        cscli capi register
-                      fi
-                        ${lib.optionalString (tokenFile != null) ''
-                          if [ ! -e "${tokenFile}" ]; then
-                            cscli console enroll "$(cat ${tokenFile})" --name ${cfg.name}
-                          fi
-                        ''}
-                    ''}
-                  '';
+                  scriptArray =
+                    [
+                      "#!${pkgs.runtimeShell}"
+                      "set -euxo pipefail"
+                      "cscli hub update"
+                    ]
+                    ++ lib.optionals (cfg.hub.collections != [ ]) [
+                      "cscli collections install ${
+                        lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.collections
+                      }"
+                    ]
+                    ++ lib.optionals (cfg.hub.scenarios != [ ]) [
+                      "cscli scenarios install ${
+                        lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.scenarios
+                      }"
+                    ]
+                    ++ lib.optionals (cfg.hub.parsers != [ ]) [
+                      "cscli parsers install ${
+                        lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.parsers
+                      }"
+                    ]
+                    ++ lib.optionals (cfg.hub.postOverflows != [ ]) [
+                      "cscli postoverflows install ${
+                        lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.postOverflows
+                      }"
+                    ]
+                    ++ lib.optionals (cfg.hub.appSecConfigs != [ ]) [
+                      "cscli appsec-configs install ${
+                        lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.appSecConfigs
+                      }"
+                    ]
+                    ++ lib.optionals (cfg.hub.appSecRules != [ ]) [
+                      "cscli appsec-rules install ${
+                        lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.appSecRules
+                      }"
+                    ]
+                    ++ lib.optionals (cfg.settings.general.api.server.enable) [
+                      ''
+                        if [ ! -s "${cfg.settings.general.api.client.credentials_path}" ]; then
+                          cscli machine add "${cfg.name}" --auto
+                        fi
+                      ''
+                    ]
+                    ++ lib.optionals (capiFile != null) [
+                      ''
+                        if ! grep -q password "${capiFile}" ]; then
+                          cscli capi register
+                        fi
+                      ''
+                    ]
+                    ++ lib.optionals (tokenFile != null) [
+                      ''
+                        if [ ! -e "${tokenFile}" ]; then
+                          cscli console enroll "$(cat ${tokenFile})" --name ${cfg.name}
+                        fi
+                      ''
+                    ];
+
+                  script = pkgs.writeScriptBin "crowdsec-setup" (lib.strings.concatStringsSep "\n" scriptArray);
                 in
-                [ "${script}/bin/crowdsec-setup" ];
+                [ "${lib.getExe script}" ];
             };
           };
         };
@@ -825,7 +835,7 @@ in
 
       users.users.${cfg.user} = {
         name = lib.mkDefault cfg.user;
-        description = lib.mkDefault "Crowdsec service user";
+        description = lib.mkDefault "CrowdSec service user";
         isSystemUser = lib.mkDefault true;
         group = lib.mkDefault cfg.group;
         extraGroups = [ "systemd-journal" ];
@@ -835,7 +845,10 @@ in
     };
 
   meta = {
-    maintainers = with lib.maintainers; [ m0ustach3 ];
+    maintainers = with lib.maintainers; [
+      m0ustach3
+      jk
+    ];
     buildDocsInSandbox = true;
   };
 }
