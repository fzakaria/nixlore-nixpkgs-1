From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/mautrix: share bridge configuration
Date: Sun, 01 Nov 2026 14:10:09 +0000
Message-ID: <581772.patch.85b8a6ceb8f5@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/85b8a6ceb8f5acbbfe4cada560a55460a4cdc0e5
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
 doc/release-notes/rl-2705.section.md          |   4 +
 nixos/doc/manual/redirects.json               |   6 +
 .../manual/release-notes/rl-2705.section.md   |   4 +
 .../services/matrix/mautrix/common.nix        | 328 ++++++++++++++++++
 .../services/matrix/mautrix/discord.nix       |  57 +--
 .../modules/services/matrix/mautrix/meta.nix  |  76 +---
 .../services/matrix/mautrix/signal.nix        | 273 +--------------
 .../services/matrix/mautrix/telegram.md       |  36 ++
 .../services/matrix/mautrix/telegram.nix      | 290 +++-------------
 .../services/matrix/mautrix/whatsapp.nix      | 276 +--------------
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/matrix/mautrix-telegram.nix       |  52 +++
 .../0001-Re-add-entrypoint.patch              |  27 --
 .../0002-use-importlib-resources.patch        |  36 --
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 126 ++-----
 15 files changed, 568 insertions(+), 1024 deletions(-)
 create mode 100644 nixos/modules/services/matrix/mautrix/common.nix
 create mode 100644 nixos/modules/services/matrix/mautrix/telegram.md
 create mode 100644 nixos/tests/matrix/mautrix-telegram.nix
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..362322a56a92 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -10,6 +10,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `mautrix-telegram` 26.09 replaces the Python bridge with the Go rewrite. Back up
+  the database, configuration, and appservice registration before upgrading. See
+  the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0).
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..55f544972dc5 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1668,6 +1668,12 @@
   "module-services-mautrix-signal-migrate-configuration": [
     "index.html#module-services-mautrix-signal-migrate-configuration"
   ],
+  "module-services-mautrix-telegram": [
+    "index.html#module-services-mautrix-telegram"
+  ],
+  "module-services-mautrix-telegram-migrate": [
+    "index.html#module-services-mautrix-telegram-migrate"
+  ],
   "module-services-mautrix-whatsapp": [
     "index.html#module-services-mautrix-whatsapp"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..1714df106c7a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -35,6 +35,10 @@
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
+- `services.mautrix-telegram` now uses the Go bridge. Update the Python settings
+  and migrate the database before enabling it. See
+  [Migrate from the Python bridge](#module-services-mautrix-telegram-migrate).
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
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
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
new file mode 100644
index 000000000000..4e99c6aa326d
--- /dev/null
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -0,0 +1,36 @@
+# Mautrix-Telegram {#module-services-mautrix-telegram}
+
+Mautrix-Telegram bridges Matrix and Telegram. To supply the MTProto API
+credentials without adding them to the Nix store, use an environment file
+containing `TELEGRAM_CFG_NETWORK__API_ID` and `TELEGRAM_CFG_NETWORK__API_HASH`.
+
+```nix
+{
+  services.mautrix-telegram = {
+    enable = true;
+    environmentFile = "/etc/mautrix/telegram.env";
+    settings = {
+      env_config_prefix = "TELEGRAM_CFG_";
+      homeserver = {
+        address = "http://127.0.0.1:8008";
+        domain = "example.org";
+      };
+      bridge.permissions."@alice:example.org" = "user";
+    };
+  };
+}
+```
+
+Create the environment file yourself or use a file supplied by your secret
+manager. The module does not create it.
+
+## Migrate from the Python bridge {#module-services-mautrix-telegram-migrate}
+
+Stop the Python bridge and back up its database, configuration, and appservice
+registration. Run Go 26.09 against the existing database to migrate it. Port
+the configuration to NixOS using `settings.network` for Telegram options and
+`settings.database` for the database connection. Preserve the migrated pickle
+key if encryption was enabled.
+
+See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0)
+for relaybot, group portal, and management room changes.
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
index efb966223136..f633d123bc26 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -1,259 +1,55 @@
 {
   config,
-  pkgs,
   lib,
+  pkgs,
   ...
 }:
 let
-  dataDir = "/var/lib/mautrix-telegram";
-  registrationFile = "${dataDir}/telegram-registration.yaml";
+  common = import ./common.nix { inherit lib pkgs; };
   cfg = config.services.mautrix-telegram;
-  settingsFormat = pkgs.formats.json { };
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-telegram-config.json" cfg.settings;
-  settingsFile = "${dataDir}/config.json";
-
 in
-{
-  options = {
-    services.mautrix-telegram = {
-      enable = lib.mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
-
-      package = lib.mkPackageOption pkgs "mautrix-telegram" { };
-
-      settings = lib.mkOption rec {
-        apply = lib.recursiveUpdate default;
-        inherit (settingsFormat) type;
-        default = {
-          homeserver = {
-            software = "standard";
-          };
-
-          appservice = rec {
-            database = "sqlite:///${dataDir}/mautrix-telegram.db";
-            database_opts = { };
-            hostname = "0.0.0.0";
-            port = 8080;
-            address = "http://localhost:${toString port}";
-          };
-
-          bridge = {
-            permissions."*" = "relaybot";
-            relaybot.whitelist = [ ];
-            double_puppet_server_map = { };
-            login_shared_secret_map = { };
-          };
-
-          logging = {
-            version = 1;
-
-            formatters.precise.format = "[%(levelname)s@%(name)s] %(message)s";
-
-            handlers.console = {
-              class = "logging.StreamHandler";
-              formatter = "precise";
-            };
-
-            loggers = {
-              mau.level = "INFO";
-              telethon.level = "INFO";
-
-              # prevent tokens from leaking in the logs:
-              # https://github.com/tulir/mautrix-telegram/issues/351
-              aiohttp.level = "WARNING";
-            };
-
-            # log to console/systemd instead of file
-            root = {
-              level = "INFO";
-              handlers = [ "console" ];
-            };
-          };
-        };
-        example = lib.literalExpression ''
-          {
-            homeserver = {
-              address = "http://localhost:8008";
-              domain = "public-domain.tld";
-            };
-
-            appservice.public = {
-              prefix = "/public";
-              external = "https://public-appservice-address/public";
-            };
-
-            bridge.permissions = {
-              "example.com" = "full";
-              "@admin:example.com" = "admin";
-            };
-            telegram = {
-              connection.use_ipv6 = true;
-            };
-          }
-        '';
-        description = ''
-          {file}`config.yaml` configuration as a Nix attribute set.
-          Configuration options should match those described in
-          [example-config.yaml](https://github.com/mautrix/telegram/blob/master/mautrix_telegram/example-config.yaml).
-
-          Secret tokens should be specified using {option}`environmentFile`
-          instead of this world-readable attribute set.
-        '';
-      };
-
-      environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          File containing environment variables to be passed to the mautrix-telegram service,
-          in which secret tokens can be specified securely by defining values for e.g.
-          `MAUTRIX_TELEGRAM_APPSERVICE_AS_TOKEN`,
-          `MAUTRIX_TELEGRAM_APPSERVICE_HS_TOKEN`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_ID`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_HASH` and optionally
-          `MAUTRIX_TELEGRAM_TELEGRAM_BOT_TOKEN`.
-
-          These environment variables can also be used to set other options by
-          replacing hierarchy levels by `.`, converting the name to uppercase
-          and prepending `MAUTRIX_TELEGRAM_`.
-          For example, the first value above maps to
-          {option}`settings.appservice.as_token`.
-
-          The environment variable values can be prefixed with `json::` to have
-          them be parsed as JSON. For example, `login_shared_secret_map` can be
-          set as follows:
-          `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET_MAP=json::{"example.com":"secret"}`.
-        '';
-      };
-
-      serviceDependencies = lib.mkOption {
-        type = with lib.types; listOf str;
-        default = lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
-        defaultText = lib.literalExpression ''
-          lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        '';
-        description = ''
-          List of Systemd services to require and wait for when starting the application service.
-        '';
-      };
-
-      registerToSynapse = lib.mkOption {
-        type = lib.types.bool;
-        default = config.services.matrix-synapse.enable;
-        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-        description = ''
-          Whether to add the bridge's app service registration file to
-          `services.matrix-synapse.settings.app_service_config_files`.
-        '';
-      };
-    };
+common.mkBridgeV2 {
+  inherit config;
+  name = "telegram";
+  description = "Mautrix-Telegram, a Matrix-Telegram puppeting bridge";
+  botDisplayName = "Telegram Bridge Bot";
+  commandPrefix = "!tg";
+  port = 8080;
+  appservice = {
+    hostname = "0.0.0.0";
+    address = "http://localhost:8080";
   };
-
-  config = lib.mkIf cfg.enable {
-
-    users.users.mautrix-telegram = {
-      isSystemUser = true;
-      group = "mautrix-telegram";
-      home = dataDir;
-      description = "Mautrix-Telegram bridge user";
-    };
-
-    users.groups.mautrix-telegram = { };
-
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
-    };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      serviceConfig.SupplementaryGroups = [ "mautrix-telegram" ];
-    };
-
-    systemd.services.mautrix-telegram = {
-      description = "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge.";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
-      path = [
-        pkgs.lottieconverter
-        pkgs.ffmpeg-headless
-      ];
-
-      # mautrix-telegram tries to generate a dotfile in the home directory of
-      # the running user if using a postgresql database:
-      #
-      #  File "python3.10/site-packages/asyncpg/connect_utils.py", line 257, in _dot_postgre>
-      #    return (pathlib.Path.home() / '.postgresql' / filename).resolve()
-      #  File "python3.10/pathlib.py", line 1000, in home
-      #    return cls("~").expanduser()
-      #  File "python3.10/pathlib.py", line 1440, in expanduser
-      #    raise RuntimeError("Could not determine home directory.")
-      # RuntimeError: Could not determine home directory.
-      environment.HOME = dataDir;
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
-          ${cfg.package}/bin/mautrix-telegram \
-            --generate-registration \
-            --config='${settingsFile}' \
-            --registration='${registrationFile}'
-        fi
-
-        old_umask=$(umask)
-        umask 0177
-        # 1. Overwrite registration tokens in config
-        #    is set, set it as the login shared secret value for the configured
-        #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
-          | .[0].appservice.hs_token = .[1].hs_token
-          | .[0]' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-
-        umask $old_umask
-      ''
-      + lib.optionalString (cfg.package ? alembic) ''
-        # run automatic database init and migration scripts
-        ${cfg.package.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
+  network.displayname_template = "{{ if .Deleted }}Deleted account {{ .UserID }}{{ else }}{{ .FullName }}{{ end }}";
+  extraPackages = [ pkgs.lottieconverter ];
+  separateRegistration = true;
+  extraAssertions = [
+    {
+      assertion =
+        !(cfg.settings ? telegram)
+        && !(cfg.settings ? bridge.relaybot)
+        && !(builtins.isString (cfg.settings.appservice.database or null));
+      message = ''
+        services.mautrix-telegram.settings contains Python bridge options
+        (telegram, bridge.relaybot, or a string appservice.database).
+        Back up the bridge database and use the Go schema (network and database).
       '';
-
-      serviceConfig = {
-        User = "mautrix-telegram";
-        Group = "mautrix-telegram";
-        Type = "simple";
-        Restart = "always";
-
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-
-        PrivateTmp = true;
-        WorkingDirectory = cfg.package; # necessary for the database migration scripts to be found
-        StateDirectory = baseNameOf dataDir;
-        UMask = "0027";
-        EnvironmentFile = cfg.environmentFile;
-
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-telegram \
-            --config='${settingsFile}'
-        '';
-      };
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [
-    euxane
-    vskilet
+    }
   ];
+  settingsExample = lib.literalExpression ''
+    {
+      homeserver.address = "http://localhost:8008";
+      homeserver.domain = "example.org";
+      bridge.permissions."@alice:example.org" = "user";
+      env_config_prefix = "TELEGRAM_CFG_";
+    }
+  '';
+  meta = {
+    buildDocsInSandbox = false;
+    doc = ./telegram.md;
+    maintainers = with lib.maintainers; [
+      euxane
+      eymeric
+      vskilet
+    ];
+  };
 }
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
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..fc1d9ea545aa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1130,6 +1130,7 @@ in
   mautrix-discord = runTest ./matrix/mautrix-discord.nix;
   mautrix-meta-postgres = runTest ./matrix/mautrix-meta-postgres.nix;
   mautrix-meta-sqlite = runTest ./matrix/mautrix-meta-sqlite.nix;
+  mautrix-telegram = runTest ./matrix/mautrix-telegram.nix;
   mealie = runTest ./mealie.nix;
   mediamtx = runTest ./mediamtx.nix;
   mediatomb = runTest ./mediatomb.nix;
diff --git a/nixos/tests/matrix/mautrix-telegram.nix b/nixos/tests/matrix/mautrix-telegram.nix
new file mode 100644
index 000000000000..f6349d09f761
--- /dev/null
+++ b/nixos/tests/matrix/mautrix-telegram.nix
@@ -0,0 +1,52 @@
+{ pkgs, ... }:
+{
+  name = "mautrix-telegram";
+  meta.maintainers = pkgs.mautrix-telegram.meta.maintainers;
+
+  nodes.server = {
+    services.matrix-synapse = {
+      enable = true;
+      settings = {
+        server_name = "homeserver";
+        database.name = "sqlite3";
+      };
+    };
+
+    services.mautrix-telegram = {
+      enable = true;
+      environmentFile = pkgs.writeText "telegram-test.env" ''
+        TELEGRAM_CFG_NETWORK__API_ID=123456
+        TELEGRAM_CFG_NETWORK__API_HASH=0123456789abcdef0123456789abcdef
+      '';
+      settings = {
+        homeserver.address = "http://127.0.0.1:8008";
+        env_config_prefix = "TELEGRAM_CFG_";
+        bridge.permissions."@alice:homeserver" = "user";
+        appservice.hostname = "127.0.0.1";
+      };
+    };
+    environment.systemPackages = [
+      pkgs.curl
+      pkgs.yq
+    ];
+  };
+
+  # Test the Matrix side without contacting Telegram.
+  testScript = ''
+    import shlex
+
+    start_all()
+    server.wait_for_unit("mautrix-telegram-registration.service")
+    server.wait_for_unit("matrix-synapse.service")
+    server.wait_for_open_port(8080)
+    registration = "/var/lib/mautrix-telegram/telegram-registration.yaml"
+    token = server.succeed(f"yq -r .as_token {registration}").strip()
+    assert token and token != "null"
+    server.wait_until_succeeds(shlex.join([
+        "curl", "--fail", "--silent", "--show-error",
+        "-H", f"Authorization: Bearer {token}", "-H", "Content-Type: application/json",
+        "--data", "{}",
+        "http://127.0.0.1:8008/_matrix/client/v1/appservice/telegram/ping?user_id=%40telegrambot%3Ahomeserver",
+    ]))
+  '';
+}
diff --git a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch b/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
deleted file mode 100644
index a1a732bbbeab..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From f4a612e1c8501d2a1683003bb121daa6d46155ca Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Sun, 29 Nov 2020 20:45:16 +0100
-Subject: [PATCH 1/2] Re-add entrypoint
-
----
- setup.py | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/setup.py b/setup.py
-index ea001e5..e1ca536 100644
---- a/setup.py
-+++ b/setup.py
-@@ -54,6 +54,12 @@ setuptools.setup(
-     extras_require=extras_require,
-     python_requires="~=3.7",
-
-+    entry_points={
-+        'console_scripts': [
-+            'mautrix-telegram=mautrix_telegram.__main__:main'
-+        ]
-+    },
-+
-     classifiers=[
-         "Development Status :: 4 - Beta",
-         "License :: OSI Approved :: GNU Affero General Public License v3 or later (AGPLv3+)",
-
diff --git a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch b/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
deleted file mode 100644
index bcacda11ca52..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/mautrix_telegram/web/public/__init__.py b/mautrix_telegram/web/public/__init__.py
-index cde3735..d911779 100644
---- a/mautrix_telegram/web/public/__init__.py
-+++ b/mautrix_telegram/web/public/__init__.py
-@@ -23,7 +23,7 @@ import time
- 
- from aiohttp import web
- from mako.template import Template
--import pkg_resources
-+from importlib.resources import files
- 
- from mautrix.types import UserID
- from mautrix.util.signed_token import sign_token, verify_token
-@@ -45,11 +45,11 @@ class PublicBridgeWebsite(AuthAPI):
-         self.secret_key = "".join(random.choices(string.ascii_lowercase + string.digits, k=64))
- 
-         self.login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/login.html.mako").read_bytes()
-         )
- 
-         self.mx_login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/matrix-login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/matrix-login.html.mako").read_bytes()
-         )
- 
-         self.app = web.Application(loop=loop)
-@@ -58,7 +58,7 @@ class PublicBridgeWebsite(AuthAPI):
-         self.app.router.add_route("GET", "/matrix-login", self.get_matrix_login)
-         self.app.router.add_route("POST", "/matrix-login", self.post_matrix_login)
-         self.app.router.add_static(
--            "/", pkg_resources.resource_filename("mautrix_telegram", "web/public/")
-+            "/", str(files("mautrix_telegram").joinpath("web/public/"))
-         )
- 
-     def make_token(self, mxid: str, endpoint: str = "/login", expires_in: int = 900) -> str:
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 2f6546a74b33..e8ee4f9627ce 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -1,115 +1,65 @@
 {
   lib,
-  fetchPypi,
+  stdenv,
+  buildGoModule,
   fetchFromGitHub,
-  python3,
-  openssl,
-
-  withE2BE ? true,
+  olm,
+  nixosTests,
+  versionCheckHook,
+  withGoolm ? false,
 }:
 
-let
-  # tulir-telethon is a fork of telethon used only by mautrix-telegram. It is
-  # built standalone rather than via telethon.overrideAttrs so it does not
-  # inherit telethon's `disabled = pythonAtLeast "3.14"` (which exists only
-  # because telethon's *tests* fail on 3.14). This fork skips the test suite.
-  #
-  # Kept as a local let binding rather than a top-level package: the upstream
-  # Python version is EOL (being rewritten in Go), so splitting it out would
-  # only add maintenance surface for code that will soon be replaced.
-  tulir-telethon = python3.pkgs.buildPythonPackage {
-    pname = "tulir_telethon";
-    version = "1.99.0a6";
-    pyproject = true;
-    src = fetchFromGitHub {
-      owner = "tulir";
-      repo = "Telethon";
-      tag = "v1.99.0a6";
-      hash = "sha256-ulnA+xKbZDOTzXYmF9oBWNBNhgxSiF+mKx1ijoCyo/w=";
-    };
-    postPatch = ''
-      substituteInPlace telethon/crypto/libssl.py --replace-fail \
-        "ctypes.util.find_library('ssl')" "'${lib.getLib openssl}/lib/libssl.so'"
-    '';
-    build-system = [
-      python3.pkgs.setuptools
-    ];
-    dependencies = with python3.pkgs; [
-      pyaes
-      rsa
-    ];
-    dontUsePytestCheck = true;
-  };
-in
-python3.pkgs.buildPythonApplication (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "0.15.3";
-  pyproject = true;
+  version = "26.11";
+  # Git tags use a different version scheme from the bridge's reported version.
+  tag = "v0.2611.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "telegram";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+    inherit (finalAttrs) tag;
+    hash = "sha256-z3jfjQyh47scBjHNThLn5DluSSS4fT21NAibWyD5Iqc=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  vendorHash = "sha256-byvTXR7gy6b/TIVfJ8bwMC/D9vqn6iwjoxBE1gkBNBc=";
 
-  patches = [
-    ./0001-Re-add-entrypoint.patch
-    ./0002-use-importlib-resources.patch
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
-  pythonRelaxDeps = [
-    "mautrix"
-    "ruamel.yaml"
-  ];
+  # The resulting binary links to libstdc++ as well as libolm.
+  buildInputs = (lib.optional (!withGoolm) olm) ++ [ stdenv.cc.cc.lib ];
 
-  dependencies =
-    with python3.pkgs;
-    [
-      ruamel-yaml
-      python-magic
-      commonmark
-      aiohttp
-      yarl
-      (mautrix.override { withOlm = withE2BE; })
-      tulir-telethon
-      asyncpg
-      mako
-      setuptools
-      # speedups
-      cryptg
-      aiodns
-      brotli
-      # qr_login
-      pillow
-      qrcode
-      # formattednumbers
-      phonenumbers
-      # metrics
-      prometheus-client
-      # sqlite
-      aiosqlite
-      # proxy support
-      pysocks
-    ]
-    ++ lib.optionals withE2BE [
-      # e2be
-      python-olm
-      pycryptodome
-      unpaddedbase64
-    ];
+  # Run the bridge's offline tests, not the vendored Telegram client's
+  # integration suite, which also exercises the live Telegram API.
+  checkPhase = ''
+    runHook preCheck
+    go test ./pkg/connector/telegramfmt ./pkg/connector/waveform
+    runHook postCheck
+  '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.tests.mautrix-telegram = nixosTests.mautrix-telegram;
 
-  # has no tests
-  doCheck = false;
+  tags = lib.optional withGoolm "goolm";
 
   meta = {
     homepage = "https://github.com/mautrix/telegram";
+    changelog = "https://github.com/mautrix/telegram/releases/tag/${finalAttrs.tag}";
     description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      bartoostveen
+      eymeric
       nyanloutre
       nickcao
     ];
