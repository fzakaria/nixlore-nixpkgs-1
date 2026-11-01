From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/mautrix: share bridge configuration
Date: Sun, 01 Nov 2026 14:10:07 +0000
Message-ID: <581772.patch.c442f81b9dfa@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/c442f81b9dfa922d67d8ca80f7b01369b753c32b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factor common option definitions, secret substitution,
application-service registration generation, and systemd setup into
nixos/modules/services/matrix/mautrix/common.nix while keeping each
bridge in its own NixOS module under
nixos/modules/services/matrix/mautrix/.

Fixes #338249

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/matrix/mautrix/common.nix        | 328 ++++++++++++++++++
 .../services/matrix/mautrix/discord.nix       |  57 +--
 .../modules/services/matrix/mautrix/meta.nix  |  76 +---
 .../services/matrix/mautrix/signal.nix        | 273 +--------------
 .../services/matrix/mautrix/whatsapp.nix      | 276 +--------------
 5 files changed, 384 insertions(+), 626 deletions(-)
 create mode 100644 nixos/modules/services/matrix/mautrix/common.nix

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
new file mode 100644
index 000000000000..74cea0084071
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -0,0 +1,328 @@
+{ lib, pkgs }:
+let
+  logging = {
+    min_level = "info";
+    writers = [
+      {
+        type = "stdout";
+        format = "pretty-colored";
+        time_format = " ";
+      }
+    ];
+  };
+
+  daemonSandbox = {
+    LockPersonality = true;
+    PrivateDevices = true;
+    PrivateTmp = true;
+    PrivateUsers = true;
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectSystem = "strict";
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+    SystemCallArchitectures = "native";
+    SystemCallErrorNumber = "EPERM";
+  };
+
+  synapseRegistration =
+    {
+      files,
+      groups ? [ ],
+      units ? [ ],
+    }:
+    {
+      services.matrix-synapse.settings.app_service_config_files = files;
+      systemd.services.matrix-synapse =
+        lib.optionalAttrs (groups != [ ]) {
+          serviceConfig.SupplementaryGroups = groups;
+        }
+        // lib.optionalAttrs (units != [ ]) {
+          wants = units;
+          after = units;
+        };
+    };
+
+  substitute =
+    template: destination:
+    lib.escapeShellArgs [
+      "${pkgs.envsubst}/bin/envsubst"
+      "-o"
+      destination
+      "-i"
+      template
+    ];
+
+  tokensFromRegistration = ''
+    .[0].appservice.as_token = .[1].as_token
+    | .[0].appservice.hs_token = .[1].hs_token
+    | .[0]
+  '';
+  tokensToRegistration = ''
+    .[1].as_token = .[0].appservice.as_token
+    | .[1].hs_token = .[0].appservice.hs_token
+    | .[1]
+  '';
+
+  mkBridgeV2 =
+    {
+      config,
+      name,
+      description,
+      botDisplayName,
+      port,
+      commandPrefix,
+      network,
+      databaseType ? "sqlite3-fk-wal",
+      appservice ? { },
+      extraPackages ? [ ],
+      extraAssertions ? [ ],
+      execCondition ? null,
+      separateRegistration ? false,
+      settingsExample ? null,
+      meta,
+    }:
+    let
+      unit = "mautrix-${name}";
+      cfg = config.services.${unit};
+      dataDir = "/var/lib/${unit}";
+      registrationFile = "${dataDir}/${name}-registration.yaml";
+      registrationUnit = "${unit}-registration.service";
+      settingsFile = "${dataDir}/config.yaml";
+      format = pkgs.formats.json { };
+      template = format.generate "${unit}-config-unsubstituted.json" cfg.settings;
+      executable = lib.getExe' cfg.package unit;
+      sharedSecret = "MAUTRIX_${lib.toUpper name}_BRIDGE_LOGIN_SHARED_SECRET";
+
+      defaults = {
+        inherit network logging;
+        bridge = {
+          command_prefix = commandPrefix;
+          relay.enabled = true;
+          permissions."*" = "relay";
+        };
+        database = {
+          type = databaseType;
+          uri = "file:${dataDir}/${unit}.db?_txlock=immediate";
+        };
+        homeserver.address = "http://localhost:8448";
+        appservice = {
+          hostname = "[::]";
+          inherit port;
+          id = name;
+          bot = {
+            username = "${name}bot";
+            displayname = botDisplayName;
+          };
+          as_token = "";
+          hs_token = "";
+          username_template = "${name}_{{.}}";
+        }
+        // appservice;
+        double_puppet = {
+          servers = { };
+          secrets = { };
+        };
+        # Do not generate keys that would be discarded when the unit restarts.
+        encryption.pickle_key = "";
+        provisioning.shared_secret = "";
+        public_media.signing_key = "";
+        direct_media.server_key = "";
+      };
+
+      defaultExample = {
+        bridge = {
+          private_chat_portal_meta = true;
+          mute_only_on_create = false;
+          permissions."example.com" = "user";
+        };
+        database = {
+          type = "postgres";
+          uri = "postgresql:///mautrix_${name}?host=/run/postgresql";
+        };
+        homeserver = {
+          address = "http://[::1]:8008";
+          domain = "my-domain.tld";
+        };
+        appservice = {
+          id = name;
+          ephemeral_events = false;
+        };
+        matrix.message_status_events = true;
+        provisioning.shared_secret = "disable";
+        backfill.enabled = true;
+        encryption = {
+          allow = true;
+          default = true;
+          require = true;
+          pickle_key = "$ENCRYPTION_PICKLE_KEY";
+        };
+      };
+
+      prepareConfig = ''
+        umask 0077
+        rm -f '${settingsFile}'
+        ${substitute template settingsFile}
+        if [ ! -f '${registrationFile}' ]; then
+          ${executable} --generate-registration \
+            --config='${settingsFile}' --registration='${registrationFile}'
+        fi
+        chmod 640 '${registrationFile}'
+
+        ${pkgs.yq}/bin/yq -s --arg secretName '${sharedSecret}' '
+          ${tokensFromRegistration}
+          | if env[$secretName] then .double_puppet.secrets[.homeserver.domain] = env[$secretName] else . end
+        ' '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
+        mv '${settingsFile}.tmp' '${settingsFile}'
+      '';
+
+      serviceAccount = {
+        User = unit;
+        Group = unit;
+        EnvironmentFile = cfg.environmentFile;
+        StateDirectory = unit;
+        WorkingDirectory = dataDir;
+      };
+
+      sandbox = daemonSandbox // {
+        NoNewPrivileges = true;
+        SystemCallFilter = [ "@system-service" ];
+        UMask = 27;
+      };
+    in
+    {
+      options.services.${unit} = {
+        enable = lib.mkEnableOption description;
+        package = lib.mkPackageOption pkgs unit { };
+
+        settings = lib.mkOption {
+          type = format.type;
+          default = defaults;
+          apply = lib.recursiveUpdate defaults;
+          description = ''
+            {file}`config.yaml` configuration as a Nix attribute set.
+            Run `${unit} -c example.yaml --generate-example-config` to generate
+            an example. Use {option}`environmentFile` for secrets.
+          '';
+          example = if settingsExample != null then settingsExample else defaultExample;
+        };
+
+        environmentFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = ''
+            File containing environment assignments for the bridge.
+            `${sharedSecret}` sets the double-puppeting secret for the configured
+            homeserver domain without putting it in the Nix store.
+          '';
+        };
+
+        serviceDependencies = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default =
+            lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
+            ++ lib.optional config.services.matrix-conduit.enable "conduit.service";
+          defaultText = lib.literalMD "The enabled local Synapse or Conduit service.";
+          description = "Systemd units to want and wait for before starting the bridge.";
+        };
+
+        registerToSynapse = lib.mkOption {
+          type = lib.types.bool;
+          default = config.services.matrix-synapse.enable;
+          defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
+          description = "Whether to add the bridge's registration to the local Synapse configuration.";
+        };
+      };
+
+      config = lib.mkIf cfg.enable (
+        lib.mkMerge [
+          (lib.mkIf cfg.registerToSynapse (synapseRegistration {
+            files = [ registrationFile ];
+            groups = [ unit ];
+            units = lib.optional separateRegistration registrationUnit;
+          }))
+          {
+            assertions = extraAssertions;
+            users.users.${unit} = {
+              isSystemUser = true;
+              group = unit;
+              home = dataDir;
+              description = "${botDisplayName} user";
+            };
+            users.groups.${unit} = { };
+
+            services.${unit}.settings.homeserver =
+              if config.services.matrix-synapse.enable then
+                { domain = lib.mkDefault config.services.matrix-synapse.settings.server_name; }
+              else
+                lib.optionalAttrs config.services.matrix-conduit.enable {
+                  domain = lib.mkDefault config.services.matrix-conduit.settings.global.server_name;
+                  address = lib.mkDefault "http://localhost:${toString config.services.matrix-conduit.settings.global.port}";
+                };
+
+            systemd.services.${unit} = {
+              inherit description;
+              wantedBy = [ "multi-user.target" ];
+              requires = lib.optional separateRegistration registrationUnit;
+              wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
+              after = [
+                "network-online.target"
+              ]
+              ++ lib.optional separateRegistration registrationUnit
+              ++ cfg.serviceDependencies;
+              path = [ pkgs.ffmpeg-headless ] ++ extraPackages;
+              preStart = lib.mkIf (!separateRegistration) prepareConfig;
+              restartTriggers = [ template ];
+              serviceConfig =
+                sandbox
+                // serviceAccount
+                // {
+                  Type = "simple";
+                  Restart = "on-failure";
+                  RestartSec = "30s";
+                  ExecCondition = lib.mkIf (execCondition != null) execCondition;
+                  ExecStart = lib.escapeShellArgs [
+                    executable
+                    "--config=${settingsFile}"
+                    "--registration=${registrationFile}"
+                  ];
+                };
+            };
+          }
+          (lib.mkIf separateRegistration {
+            systemd.services."${unit}-registration" = {
+              description = "Prepare ${description} registration";
+              script = prepareConfig;
+              restartTriggers = [ template ];
+              serviceConfig =
+                sandbox
+                // serviceAccount
+                // {
+                  Type = "oneshot";
+                  RemainAfterExit = true;
+                  ExecCondition = lib.mkIf (execCondition != null) execCondition;
+                };
+            };
+          })
+        ]
+      );
+
+      inherit meta;
+    };
+in
+{
+  inherit
+    logging
+    daemonSandbox
+    synapseRegistration
+    substitute
+    tokensFromRegistration
+    tokensToRegistration
+    mkBridgeV2
+    ;
+}
diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
index a1029a169f7a..b68cf2079a6f 100644
--- a/nixos/modules/services/matrix/mautrix/discord.nix
+++ b/nixos/modules/services/matrix/mautrix/discord.nix
@@ -5,6 +5,7 @@
   ...
 }:
 let
+  common = import ./common.nix { inherit lib pkgs; };
   defaultDataDir = "/var/lib/mautrix-discord";
   cfg = config.services.mautrix-discord;
   dataDir = cfg.dataDir;
@@ -17,6 +18,11 @@ let
   ++ (lib.lists.optional config.services.dendrite.enable "dendrite.service");
 
   registrationFile = "${dataDir}/discord-registration.yaml";
+  synapseRegistration = common.synapseRegistration {
+    files = [ registrationFile ];
+    groups = [ "mautrix-discord" ];
+    units = [ "mautrix-discord-registration.service" ];
+  };
 
   settingsFile = "${dataDir}/config.yaml";
   settingsFileUnformatted = format.generate "discord-config-unsubstituted.yaml" cfg.settings;
@@ -47,16 +53,7 @@ let
 
     bridge.permissions."*" = "relay";
 
-    logging = {
-      min_level = "info";
-      writers = [
-        {
-          type = "stdout";
-          format = "pretty-colored";
-          time_format = " ";
-        }
-      ];
-    };
+    inherit (common) logging;
   };
 in
 {
@@ -142,23 +139,14 @@ in
 
     users.groups.mautrix-discord = { };
 
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
+    services.matrix-synapse = lib.mkIf cfg.registerToSynapse synapseRegistration.services.matrix-synapse;
 
     systemd.tmpfiles.rules = [
       "d ${cfg.dataDir} 770 mautrix-discord mautrix-discord -"
     ];
 
     systemd.services = {
-      matrix-synapse = lib.mkIf cfg.registerToSynapse {
-        serviceConfig.SupplementaryGroups = [
-          "mautrix-discord"
-        ];
-        # Make synapse depend on the registration service when auto-registering
-        wants = [ "mautrix-discord-registration.service" ];
-        after = [ "mautrix-discord-registration.service" ];
-      };
+      matrix-synapse = lib.mkIf cfg.registerToSynapse synapseRegistration.systemd.services.matrix-synapse;
 
       mautrix-discord-registration = {
         description = "Mautrix-Discord registration generation service";
@@ -168,7 +156,6 @@ in
 
         path = [
           pkgs.yq
-          pkgs.envsubst
           cfg.package
         ];
 
@@ -179,7 +166,7 @@ in
           old_umask=$(umask)
           umask 0177
 
-          envsubst -o '${settingsFile}' -i '${settingsFileUnformatted}'
+          ${common.substitute settingsFileUnformatted settingsFile}
 
           # Check if config has tokens or uses defaults
           as_token=$(yq -r '.appservice.as_token' '${settingsFile}')
@@ -197,7 +184,7 @@ in
           # If config has default tokens but registration exists, restore tokens from registration
           if [[ $config_has_tokens == "false" && $registration_exists == "true" ]]; then
             echo "Restoring tokens from existing registration"
-            yq -sY '.[0].appservice.as_token = .[1].as_token | .[0].appservice.hs_token = .[1].hs_token | .[0]' \
+            yq -sY '${common.tokensFromRegistration}' \
               '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
             mv '${settingsFile}.tmp' '${settingsFile}'
           fi
@@ -229,7 +216,7 @@ in
           rm '${settingsFile}.tmp'
 
           # Ensure registration file has the same tokens as config (mautrix-discord may regenerate them)
-          yq -sY '.[1].as_token = .[0].appservice.as_token | .[1].hs_token = .[0].appservice.hs_token | .[1]' \
+          yq -sY '${common.tokensToRegistration}' \
             '${settingsFile}' '${registrationFile}' > '${registrationFile}.tmp'
           mv '${registrationFile}.tmp' '${registrationFile}'
 
@@ -273,11 +260,10 @@ in
           pkgs.ffmpeg-headless
         ];
 
-        serviceConfig = {
+        serviceConfig = common.daemonSandbox // {
           Type = "simple";
           User = "mautrix-discord";
           Group = "mautrix-discord";
-          PrivateUsers = true;
           Restart = "on-failure";
           RestartSec = 30;
           WorkingDirectory = dataDir;
@@ -287,24 +273,8 @@ in
           '';
           EnvironmentFile = cfg.environmentFile;
 
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectControlGroups = true;
-          PrivateDevices = true;
-          PrivateTmp = true;
-          RestrictSUIDSGID = true;
-          RestrictRealtime = true;
-          LockPersonality = true;
-          ProtectKernelLogs = true;
-          ProtectHostname = true;
-          ProtectClock = true;
-
           UMask = "027";
 
-          SystemCallArchitectures = "native";
-          SystemCallErrorNumber = "EPERM";
           SystemCallFilter = "@system-service";
           ReadWritePaths = [ cfg.dataDir ];
         };
@@ -317,6 +287,7 @@ in
 
   meta = {
     maintainers = with lib.maintainers; [
+      eymeric
       mistyttm
     ];
     doc = ./discord.md;
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
index 9fbd58b18d2a..c6d757362bc6 100644
--- a/nixos/modules/services/matrix/mautrix/meta.nix
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -6,6 +6,7 @@
 }:
 
 let
+  common = import ./common.nix { inherit lib pkgs; };
   settingsFormat = pkgs.formats.yaml { };
 
   upperConfig = config;
@@ -26,6 +27,12 @@ let
   registerToSynapseInstances = lib.filterAttrs (
     name: config: config.enable && config.registerToSynapse
   ) config.services.mautrix-meta.instances;
+  synapseRegistration = common.synapseRegistration {
+    files = map (instance: instance.registrationFile) (lib.attrValues registerToSynapseInstances);
+    units = map (instance: instance.registrationServiceUnit) (
+      lib.attrValues registerToSynapseInstances
+    );
+  };
 in
 {
   options = {
@@ -131,14 +138,7 @@ in
                       };
                     };
 
-                    logging = {
-                      min_level = "info";
-                      writers = lib.singleton {
-                        type = "stdout";
-                        format = "pretty-colored";
-                        time_format = " ";
-                      };
-                    };
+                    inherit (common) logging;
 
                     network = {
                       mode = "";
@@ -406,30 +406,11 @@ in
         members = lib.lists.optional config.services.matrix-synapse.enable "matrix-synapse";
       };
 
-      services.matrix-synapse = lib.mkIf (config.services.matrix-synapse.enable) (
-        let
-          registrationFiles = lib.attrValues (
-            lib.mapAttrs (name: cfg: cfg.registrationFile) registerToSynapseInstances
-          );
-        in
-        {
-          settings.app_service_config_files = registrationFiles;
-        }
-      );
+      services.matrix-synapse = lib.mkIf config.services.matrix-synapse.enable synapseRegistration.services.matrix-synapse;
 
       systemd.services = lib.mkMerge [
         {
-          matrix-synapse = lib.mkIf (config.services.matrix-synapse.enable) (
-            let
-              registrationServices = lib.attrValues (
-                lib.mapAttrs (name: cfg: cfg.registrationServiceUnit) registerToSynapseInstances
-              );
-            in
-            {
-              wants = registrationServices;
-              after = registrationServices;
-            }
-          );
+          matrix-synapse = lib.mkIf config.services.matrix-synapse.enable synapseRegistration.systemd.services.matrix-synapse;
         }
 
         (lib.mapAttrs' (
@@ -439,7 +420,6 @@ in
 
             path = [
               pkgs.yq
-              pkgs.envsubst
               upperCfg.package
             ];
 
@@ -449,9 +429,7 @@ in
               rm -f '${settingsFile cfg}'
               old_umask=$(umask)
               umask 0177
-              envsubst \
-                -o '${settingsFile cfg}' \
-                -i '${settingsFileUnsubstituted cfg}'
+              ${common.substitute (settingsFileUnsubstituted cfg) (settingsFile cfg)}
 
               config_has_tokens=$(yq '.appservice | has("as_token") and has("hs_token")' '${settingsFile cfg}')
               registration_already_exists=$([[ -f '${cfg.registrationFile}' ]] && echo "true" || echo "false")
@@ -463,9 +441,7 @@ in
               # is already generated, override tokens in config to make sure they are not lost
               if [[ $config_has_tokens == "false" && $registration_already_exists == "true" ]]; then
                 echo "Copying as_token, hs_token from registration into configuration"
-                yq -sY '.[0].appservice.as_token = .[1].as_token
-                  | .[0].appservice.hs_token = .[1].hs_token
-                  | .[0]' '${settingsFile cfg}' '${cfg.registrationFile}' \
+                yq -sY '${common.tokensFromRegistration}' '${settingsFile cfg}' '${cfg.registrationFile}' \
                   > '${settingsFile cfg}.tmp'
                 mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
               fi
@@ -484,9 +460,7 @@ in
               # no tokens configured, and new were just generated by generate registration for first time
               if [[ $config_has_tokens == "false" && $registration_already_exists == "false" ]]; then
                 echo "Copying newly generated as_token, hs_token from registration into configuration"
-                yq -sY '.[0].appservice.as_token = .[1].as_token
-                  | .[0].appservice.hs_token = .[1].hs_token
-                  | .[0]' '${settingsFile cfg}' '${cfg.registrationFile}' \
+                yq -sY '${common.tokensFromRegistration}' '${settingsFile cfg}' '${cfg.registrationFile}' \
                   > '${settingsFile cfg}.tmp'
                 mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
               fi
@@ -494,9 +468,7 @@ in
               # Make sure correct tokens are in the registration file
               if [[ $config_has_tokens == "true" || $registration_already_exists == "true" ]]; then
                 echo "Copying as_token, hs_token from configuration to the registration file"
-                yq -sY '.[1].as_token = .[0].appservice.as_token
-                  | .[1].hs_token = .[0].appservice.hs_token
-                  | .[1]' '${settingsFile cfg}' '${cfg.registrationFile}' \
+                yq -sY '${common.tokensToRegistration}' '${settingsFile cfg}' '${cfg.registrationFile}' \
                   > '${cfg.registrationFile}.tmp'
                 mv '${cfg.registrationFile}.tmp' '${cfg.registrationFile}'
               fi
@@ -536,32 +508,16 @@ in
             wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
             after = [ "network-online.target" ] ++ cfg.serviceDependencies;
 
-            serviceConfig = {
+            serviceConfig = common.daemonSandbox // {
               Type = "simple";
 
               User = "mautrix-meta-${name}";
               Group = "mautrix-meta";
-              PrivateUsers = true;
 
-              LockPersonality = true;
               MemoryDenyWriteExecute = true;
               NoNewPrivileges = true;
-              PrivateDevices = true;
-              PrivateTmp = true;
-              ProtectClock = true;
-              ProtectControlGroups = true;
-              ProtectHome = true;
-              ProtectHostname = true;
-              ProtectKernelLogs = true;
-              ProtectKernelModules = true;
-              ProtectKernelTunables = true;
-              ProtectSystem = "strict";
               Restart = "on-failure";
               RestartSec = "30s";
-              RestrictRealtime = true;
-              RestrictSUIDSGID = true;
-              SystemCallArchitectures = "native";
-              SystemCallErrorNumber = "EPERM";
               SystemCallFilter = [ "@system-service" ];
               UMask = 27;
 
@@ -622,5 +578,5 @@ in
     }
   ];
 
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.eymeric ];
 }
diff --git a/nixos/modules/services/matrix/mautrix/signal.nix b/nixos/modules/services/matrix/mautrix/signal.nix
index 2bcab7185981..cb327869d31b 100644
--- a/nixos/modules/services/matrix/mautrix/signal.nix
+++ b/nixos/modules/services/matrix/mautrix/signal.nix
@@ -1,275 +1,26 @@
 {
-  lib,
   config,
+  lib,
   pkgs,
   ...
 }:
 let
-  cfg = config.services.mautrix-signal;
-  dataDir = "/var/lib/mautrix-signal";
-  registrationFile = "${dataDir}/signal-registration.yaml";
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-signal-config-unsubstituted.json" cfg.settings;
-  settingsFormat = pkgs.formats.json { };
-  appservicePort = 29328;
-
-  # to be used with a list of lib.mkIf values
-  optOneOf = lib.lists.findFirst (value: value.condition) (lib.mkIf false null);
-  mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
-  defaultConfig = {
-    network = {
-      displayname_template = "{{or .ProfileName .PhoneNumber \"Unknown user\"}}";
-    };
-    bridge = {
-      command_prefix = "!signal";
-      relay.enabled = true;
-      permissions."*" = "relay";
-    };
-    database = {
-      type = "sqlite3";
-      uri = "file:${dataDir}/mautrix-signal.db?_txlock=immediate";
-    };
-    homeserver.address = "http://localhost:8448";
-    appservice = {
-      hostname = "[::]";
-      port = appservicePort;
-      id = "signal";
-      bot = {
-        username = "signalbot";
-        displayname = "Signal Bridge Bot";
-      };
-      as_token = "";
-      hs_token = "";
-      username_template = "signal_{{.}}";
-    };
-    double_puppet = {
-      servers = { };
-      secrets = { };
-    };
-    # By default, the following keys/secrets are set to `generate`. This would break when the service
-    # is restarted, since the previously generated configuration will be overwritten everytime.
-    # If encryption is enabled, it's recommended to set those keys via `environmentFile`.
-    encryption.pickle_key = "";
-    provisioning.shared_secret = "";
-    public_media.signing_key = "";
-    direct_media.server_key = "";
-    logging = {
-      min_level = "info";
-      writers = lib.singleton {
-        type = "stdout";
-        format = "pretty-colored";
-        time_format = " ";
-      };
-    };
-  };
-
+  common = import ./common.nix { inherit lib pkgs; };
 in
-{
-  options.services.mautrix-signal = {
-    enable = lib.mkEnableOption "mautrix-signal, a Matrix-Signal puppeting bridge";
-
-    package = lib.mkPackageOption pkgs "mautrix-signal" { };
-
-    settings = lib.mkOption {
-      apply = lib.recursiveUpdate defaultConfig;
-      type = settingsFormat.type;
-      default = defaultConfig;
-      description = ''
-        {file}`config.yaml` configuration as a Nix attribute set.
-        Configuration options should match those described in the example configuration.
-        Get an example configuration by executing `mautrix-signal -c example.yaml --generate-example-config`
-        Secret tokens should be specified using {option}`environmentFile`
-        instead of this world-readable attribute set.
-      '';
-      example = {
-        bridge = {
-          private_chat_portal_meta = true;
-          mute_only_on_create = false;
-          permissions = {
-            "example.com" = "user";
-          };
-        };
-        database = {
-          type = "postgres";
-          uri = "postgresql:///mautrix_signal?host=/run/postgresql";
-        };
-        homeserver = {
-          address = "http://[::1]:8008";
-          domain = "my-domain.tld";
-        };
-        appservice = {
-          id = "signal";
-          ephemeral_events = false;
-        };
-        matrix.message_status_events = true;
-        provisioning = {
-          shared_secret = "disable";
-        };
-        backfill.enabled = true;
-        encryption = {
-          allow = true;
-          default = true;
-          require = true;
-          pickle_key = "$ENCRYPTION_PICKLE_KEY";
-        };
-      };
-    };
-
-    environmentFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      description = ''
-        File containing environment variables to be passed to the mautrix-signal service.
-        If an environment variable `MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET` is set,
-        then its value will be used in the configuration file for the option
-        `double_puppet.secrets` without leaking it to the store, using the configured
-        `homeserver.domain` as key.
-      '';
-    };
-
-    serviceDependencies = lib.mkOption {
-      type = with lib.types; listOf str;
-      default =
-        (lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-        ++ (lib.optional config.services.matrix-conduit.enable "conduit.service");
-      defaultText = lib.literalExpression ''
-        (optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
-        ++ (optional config.services.matrix-conduit.enable "conduit.service")
-      '';
-      description = ''
-        List of systemd units to require and wait for when starting the application service.
-      '';
-    };
-
-    registerToSynapse = lib.mkOption {
-      type = lib.types.bool;
-      default = config.services.matrix-synapse.enable;
-      defaultText = lib.literalExpression ''
-        config.services.matrix-synapse.enable
-      '';
-      description = ''
-        Whether to add the bridge's app service registration file to
-        `services.matrix-synapse.settings.app_service_config_files`.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-signal = {
-      isSystemUser = true;
-      group = "mautrix-signal";
-      home = dataDir;
-      description = "Mautrix-Signal bridge user";
-    };
-
-    users.groups.mautrix-signal = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-signal" ];
-    };
-
-    # Note: this is defined here to avoid the docs depending on `config`
-    services.mautrix-signal.settings.homeserver = optOneOf (
-      with config.services;
-      [
-        (lib.mkIf matrix-synapse.enable (mkDefaults {
-          domain = matrix-synapse.settings.server_name;
-        }))
-        (lib.mkIf matrix-conduit.enable (mkDefaults {
-          domain = matrix-conduit.settings.global.server_name;
-          address = "http://localhost:${toString matrix-conduit.settings.global.port}";
-        }))
-      ]
-    );
-
-    systemd.services.mautrix-signal = {
-      description = "mautrix-signal, a Matrix-Signal puppeting bridge.";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      # ffmpeg is required for conversion of voice messages
-      path = [ pkgs.ffmpeg-headless ];
-
-      preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
-        old_umask=$(umask)
-        umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
-        # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-signal \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-        chmod 640 ${registrationFile}
-
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        # 2. If environment variable MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]
-          | if env.MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET then .double_puppet.secrets.[.homeserver.domain] = env.MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET else . end' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-        umask $old_umask
-      '';
-
-      serviceConfig = {
-        User = "mautrix-signal";
-        Group = "mautrix-signal";
-        EnvironmentFile = cfg.environmentFile;
-        StateDirectory = baseNameOf dataDir;
-        WorkingDirectory = dataDir;
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-signal \
-          --config='${settingsFile}' \
-          --registration='${registrationFile}'
-        '';
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        Restart = "on-failure";
-        RestartSec = "30s";
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = [ "@system-service" ];
-        Type = "simple";
-        UMask = 27;
-      };
-      restartTriggers = [ settingsFileUnsubstituted ];
-    };
-  };
+common.mkBridgeV2 {
+  inherit config;
+  name = "signal";
+  description = "mautrix-signal, a Matrix-Signal puppeting bridge";
+  botDisplayName = "Signal Bridge Bot";
+  port = 29328;
+  commandPrefix = "!signal";
+  databaseType = "sqlite3";
+  network.displayname_template = "{{or .ProfileName .PhoneNumber \"Unknown user\"}}";
   meta = {
     buildDocsInSandbox = false;
     doc = ./signal.md;
     maintainers = with lib.maintainers; [
+      eymeric
       pentane
       frederictobiasc
     ];
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.nix b/nixos/modules/services/matrix/mautrix/whatsapp.nix
index f7bc27997308..f0e0076f0aa1 100644
--- a/nixos/modules/services/matrix/mautrix/whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.nix
@@ -1,277 +1,29 @@
 {
-  lib,
   config,
+  lib,
   pkgs,
   ...
 }:
 let
-  cfg = config.services.mautrix-whatsapp;
-  dataDir = "/var/lib/mautrix-whatsapp";
-  registrationFile = "${dataDir}/whatsapp-registration.yaml";
-  settingsFile = "${dataDir}/config.yaml";
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-whatsapp-config-unsubstituted.json" cfg.settings;
-  settingsFormat = pkgs.formats.json { };
-  appservicePort = 29318;
-
-  # to be used with a list of lib.mkIf values
-  optOneOf = lib.lists.findFirst (value: value.condition) (lib.mkIf false null);
-  mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);
-  defaultConfig = {
-    network = {
-      displayname_template = "{{or .BusinessName .PushName .Phone}} (WA)";
-      identity_change_notices = true;
-      history_sync = {
-        request_full_sync = true;
-      };
-    };
-    bridge = {
-      command_prefix = "!wa";
-      relay.enabled = true;
-      permissions."*" = "relay";
-    };
-    database = {
-      type = "sqlite3-fk-wal";
-      uri = "file:${dataDir}/mautrix-whatsapp.db?_txlock=immediate";
-    };
-    homeserver.address = "http://localhost:8448";
-    appservice = {
-      hostname = "[::]";
-      port = appservicePort;
-      id = "whatsapp";
-      bot = {
-        username = "whatsappbot";
-        displayname = "WhatsApp Bridge Bot";
-      };
-      as_token = "";
-      hs_token = "";
-      username_template = "whatsapp_{{.}}";
-    };
-    double_puppet = {
-      servers = { };
-      secrets = { };
-    };
-    # By default, the following keys/secrets are set to `generate`. This would break when the service
-    # is restarted, since the previously generated configuration will be overwritten everytime.
-    # If encryption is enabled, it's recommended to set those keys via `environmentFile`.
-    encryption.pickle_key = "";
-    provisioning.shared_secret = "";
-    public_media.signing_key = "";
-    direct_media.server_key = "";
-    logging = {
-      min_level = "info";
-      writers = lib.singleton {
-        type = "stdout";
-        format = "pretty-colored";
-        time_format = " ";
-      };
-    };
-  };
-
+  common = import ./common.nix { inherit lib pkgs; };
 in
-{
-  options.services.mautrix-whatsapp = {
-    enable = lib.mkEnableOption "mautrix-whatsapp, a Matrix-WhatsApp puppeting bridge";
-
-    package = lib.mkPackageOption pkgs "mautrix-whatsapp" { };
-
-    settings = lib.mkOption {
-      apply = lib.recursiveUpdate defaultConfig;
-      type = settingsFormat.type;
-      default = defaultConfig;
-      description = ''
-        {file}`config.yaml` configuration as a Nix attribute set.
-        Configuration options should match those described in the example configuration.
-        Get an example configuration by executing `mautrix-whatsapp -c example.yaml --generate-example-config`
-        Secret tokens should be specified using {option}`environmentFile`
-        instead of this world-readable attribute set.
-      '';
-      example = {
-        bridge = {
-          private_chat_portal_meta = true;
-          mute_only_on_create = false;
-          permissions = {
-            "example.com" = "user";
-          };
-        };
-        database = {
-          type = "postgres";
-          uri = "postgresql:///mautrix_whatsapp?host=/run/postgresql";
-        };
-        homeserver = {
-          address = "http://[::1]:8008";
-          domain = "my-domain.tld";
-        };
-        appservice = {
-          id = "whatsapp";
-          ephemeral_events = false;
-        };
-        matrix.message_status_events = true;
-        provisioning = {
-          shared_secret = "disable";
-        };
-        backfill.enabled = true;
-        encryption = {
-          allow = true;
-          default = true;
-          require = true;
-          pickle_key = "$ENCRYPTION_PICKLE_KEY";
-        };
-      };
-    };
-
-    environmentFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      description = ''
-        File containing environment variables to be passed to the mautrix-whatsapp service.
-        If an environment variable `MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET` is set,
-        then its value will be used in the configuration file for the option
-        `double_puppet.secrets` without leaking it to the store, using the configured
-        `homeserver.domain` as key.
-      '';
-    };
-
-    serviceDependencies = lib.mkOption {
-      type = with lib.types; listOf str;
-      default =
-        lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        ++ lib.optional config.services.matrix-conduit.enable "conduit.service";
-      defaultText = lib.literalExpression ''
-        optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        ++ optional config.services.matrix-conduit.enable "conduit.service"
-      '';
-      description = ''
-        List of systemd units to require and wait for when starting the application service.
-      '';
-    };
-
-    registerToSynapse = lib.mkOption {
-      type = lib.types.bool;
-      default = config.services.matrix-synapse.enable;
-      defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-      description = ''
-        Whether to add the bridge's app service registration file to
-        `services.matrix-synapse.settings.app_service_config_files`.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-whatsapp = {
-      isSystemUser = true;
-      group = "mautrix-whatsapp";
-      home = dataDir;
-      description = "Mautrix-WhatsApp bridge user";
-    };
-
-    users.groups.mautrix-whatsapp = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-whatsapp" ];
-    };
-
-    # Note: this is defined here to avoid the docs depending on `config`
-    services.mautrix-whatsapp.settings.homeserver = optOneOf (
-      with config.services;
-      [
-        (lib.mkIf matrix-synapse.enable (mkDefaults {
-          domain = matrix-synapse.settings.server_name;
-        }))
-        (lib.mkIf matrix-conduit.enable (mkDefaults {
-          domain = matrix-conduit.settings.global.server_name;
-          address = "http://localhost:${toString matrix-conduit.settings.global.port}";
-        }))
-      ]
-    );
-
-    systemd.services.mautrix-whatsapp = {
-      description = "Mautrix-WhatsApp, a Matrix-WhatsApp puppeting bridge";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      # ffmpeg is required for conversion of voice messages
-      path = [ pkgs.ffmpeg-headless ];
-
-      preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
-        old_umask=$(umask)
-        umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
-        # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-whatsapp \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-        chmod 640 ${registrationFile}
-
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        # 2. If environment variable MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]
-          | if env.MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET then .double_puppet.secrets.[.homeserver.domain] = env.MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET else . end' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-        umask $old_umask
-      '';
-
-      serviceConfig = {
-        User = "mautrix-whatsapp";
-        Group = "mautrix-whatsapp";
-        EnvironmentFile = cfg.environmentFile;
-        StateDirectory = baseNameOf dataDir;
-        WorkingDirectory = dataDir;
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-whatsapp \
-          --config='${settingsFile}' \
-          --registration='${registrationFile}'
-        '';
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        Restart = "on-failure";
-        RestartSec = "30s";
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = [ "@system-service" ];
-        Type = "simple";
-        UMask = 27;
-      };
-      restartTriggers = [ settingsFileUnsubstituted ];
-    };
+common.mkBridgeV2 {
+  inherit config;
+  name = "whatsapp";
+  description = "Mautrix-WhatsApp, a Matrix-WhatsApp puppeting bridge";
+  botDisplayName = "WhatsApp Bridge Bot";
+  port = 29318;
+  commandPrefix = "!wa";
+  network = {
+    displayname_template = "{{or .BusinessName .PushName .Phone}} (WA)";
+    identity_change_notices = true;
+    history_sync.request_full_sync = true;
   };
   meta = {
     buildDocsInSandbox = false;
     doc = ./whatsapp.md;
     maintainers = with lib.maintainers; [
+      eymeric
       pentane
       frederictobiasc
     ];
