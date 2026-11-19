From: "0x57e11a" <stella@lifeless.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/stalwart.provision: init module
Date: Thu, 19 Nov 2026 12:04:38 +0000
Message-ID: <590402.patch.4be0d167bfd7@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402/commits/4be0d167bfd745610ff71ea188ce8d2be60f0a05
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows fully-declarative configuration of Stalwart using the `stalwart-cli apply` command.
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   3 +-
 nixos/modules/services/mail/stalwart.nix      | 448 ------------------
 .../services/mail/stalwart/default.nix        | 448 ++++++++++++++++++
 .../mail/stalwart/provision-check-sort.lua    | 407 ++++++++++++++++
 .../services/mail/stalwart/provision.nix      | 226 +++++++++
 6 files changed, 1085 insertions(+), 449 deletions(-)
 delete mode 100644 nixos/modules/services/mail/stalwart.nix
 create mode 100644 nixos/modules/services/mail/stalwart/default.nix
 create mode 100644 nixos/modules/services/mail/stalwart/provision-check-sort.lua
 create mode 100644 nixos/modules/services/mail/stalwart/provision.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e67d9b93e9c1..be289aa56382 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -125,6 +125,8 @@
 
 - [OnlyOffice](https://www.onlyoffice.com), a free and open-source office suite. Available as [programs.onlyoffice](#opt-programs.onlyoffice.enable).
 
+- [stalwart-provision](https://stalw.art/docs/management/cli/apply/), a system allowing the all-in-one Stalwart collaboration and mail server to be fully declaratively configured with Nix. Available as [services.stalwart.provision](#opt-services.stalwart.provision.enable)
+
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
 - [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..ce1145e50d22 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -843,7 +843,8 @@
   ./services/mail/rss2email.nix
   ./services/mail/schleuder.nix
   ./services/mail/spamassassin.nix
-  ./services/mail/stalwart.nix
+  ./services/mail/stalwart/default.nix
+  ./services/mail/stalwart/provision.nix
   ./services/mail/sympa.nix
   ./services/mail/tlsrpt.nix
   ./services/mail/zeyple.nix
diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
deleted file mode 100644
index 0cc7bc2adbf8..000000000000
--- a/nixos/modules/services/mail/stalwart.nix
+++ /dev/null
@@ -1,448 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.stalwart;
-
-  since0_16 = lib.versionAtLeast cfg.package.version "0.16";
-  configFormatName = if since0_16 then "json" else "toml";
-  configFormat = pkgs.formats.${configFormatName} { };
-  configFile = configFormat.generate "stalwart.${configFormatName}" cfg.settings;
-  useLegacyStorage = lib.versionOlder cfg.stateVersion "24.11";
-  pre2605 = lib.versionOlder cfg.stateVersion "26.05";
-  stalwartIdentifier = if pre2605 then "stalwart-mail" else "stalwart";
-  stalwartIdentifierText = ''if lib.versionOlder config.services.stalwart.stateVersion "26.05" then "stalwart-mail" else "stalwart"'';
-
-in
-{
-  imports = [
-    # since 0.12.0 (2025-05-26) release, upstream re-branded project to 'stalwart' due to inclusion of collaboration features (CalDAV, CardDAV, and WebDAV)
-    #  https://github.com/stalwartlabs/stalwart/releases/tag/v0.12.0
-    (lib.mkRenamedOptionModule [ "services" "stalwart-mail" ] [ "services" "stalwart" ])
-  ];
-  options.services.stalwart = {
-    enable = lib.mkEnableOption "the all-in-one collaboration and mail server, Stalwart";
-
-    stateVersion = lib.mkOption {
-      type = lib.types.str;
-      description = ''
-        The version of this module (=version of NixOS) when this module was first enabled on this particular machine, used to maintain compatibility with application data created on older versions of this module.
-
-        See {option}`system.stateVersion` for details on the NixOS-global equivalent to this option.
-      '';
-    };
-
-    package = lib.mkPackageOption pkgs "stalwart" { };
-
-    openFirewall = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Whether to open TCP firewall ports on all interfaces, which are specified in:
-        - {option}`services.stalwart.settings.server.listener` in v0.15
-        - {option}`services.stalwart.recovery.port` in v0.16+ if {option}`services.stalwart.recovery.enable`
-        - {option}`services.stalwart.provision.objects.NetworkListener.objects` in v0.16+ if {option}`services.stalwart.provision.enable`
-      '';
-    };
-
-    settings = lib.mkOption {
-      # previously this was `inherit (configFormat) type;`, however now the config format is dependent on the package version,
-      # choosing toml <0.16 and json >=0.16. thankfully, the `type` of the `json` format is identical to `toml` except the base value type is nullable
-      type = (pkgs.formats.json { }).type;
-      default = { };
-      description = ''
-        Configuration options for the Stalwart server.
-        See <https://stalw.art/docs/configuration> for available options.
-
-        By default, the module is configured to store everything locally.
-      '';
-    };
-
-    dataDir = lib.mkOption {
-      type = lib.types.path;
-      default = "/var/lib/${stalwartIdentifier}";
-      defaultText = lib.literalExpression "/var/lib/\${${stalwartIdentifierText}}";
-      description = ''
-        Data directory for stalwart
-      '';
-    };
-
-    user = lib.mkOption {
-      type = lib.types.str;
-      default = stalwartIdentifier;
-      defaultText = lib.literalExpression stalwartIdentifierText;
-      description = ''
-        User ownership of service
-      '';
-    };
-
-    group = lib.mkOption {
-      type = lib.types.str;
-      default = stalwartIdentifier;
-      defaultText = lib.literalExpression stalwartIdentifierText;
-      description = ''
-        Group ownership of service
-      '';
-    };
-
-    url = lib.mkOption {
-      type = lib.types.str;
-      description = ''
-        The public URL of the instance.
-      '';
-    };
-
-    recovery = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to run in recovery mode, serving the web UI on `services.stalwart.recovery.port`.
-
-          See the Stalwart documentation section "[Recovery mode](https://stalw.art/docs/configuration/recovery-mode/)"
-          for details.
-        '';
-      };
-      port = lib.mkOption {
-        type = lib.types.port;
-        default = 8080;
-        description = ''
-          The port to serve the web UI on in bootstrap/recovery mode.
-        '';
-      };
-      logLevel = lib.mkOption {
-        type = lib.types.enum [
-          "error"
-          "warn"
-          "info"
-          "debug"
-          "trace"
-        ];
-        default = "info";
-        description = ''
-          The log level to be used in recovery mode.
-
-          See the Stalwart documentation on "[TracingLevel](https://stalw.art/docs/ref/object/log/#tracinglevel)" for details.
-        '';
-      };
-    };
-
-    admin = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable the fallback administrator.
-
-          This user is available in both recovery and production modes.
-        '';
-      };
-      username = lib.mkOption {
-        type = lib.types.str;
-        description = ''
-          The username of the fallback administrator used with {option}`admin.enable`.
-
-          For providing the user's password, a credential with an identifier matching the value of {option}`admin.username`
-          is required.
-
-          For it to be automatically used, it can be provided through one of systemd's lookup locations for systemd-credentials,
-          e.g. by creating the file `/run/credstore/fallback_admin`, containing the user's plain-text password.
-          See {manpage}`systemd.exec(5)` (section "CREDENTIALS") and {option}`credentials` for details.
-          Alternatively, configure the corresponding credential with a custom source path explicitly via {option}`credentials`
-          and ensure its key matches {option}`username`.
-        '';
-        example = "fallback_admin";
-      };
-    };
-
-    environmentFile = lib.mkOption {
-      description = ''
-        Path to a file containing extra Stalwart environment variables in the systemd `EnvironmentFile` format.
-        Refer to the [documentation](https://stalw.art/docs/configuration/environment-variables/) for config options.
-
-        This can be used to pass basic config data to Stalwart without putting them in the Nix store.
-      '';
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      example = "/run/temporary-troubleshooting/stalwart-env";
-    };
-
-    credentials = lib.mkOption {
-      description = ''
-        Systemd credentials used to configure Stalwart secrets.
-
-        These secrets can be accessed in configuration values with
-        macros such as `%{file:/run/credentials/stalwart.service/VAR_NAME}%` on 0.15.x,
-        or `filePath` in `"@type" = "File"` secrets on 0.16+.
-
-        See {manpage}`systemd.exec(5)` (section "CREDENTIALS") for details.
-      '';
-      type = lib.types.attrsOf lib.types.path;
-      default = { };
-      example = {
-        fallback_admin = "/run/credstore/stalwart.fallback_admin_password";
-      };
-    };
-
-  };
-
-  config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = cfg.recovery.enable -> since0_16;
-        message = "<option>services.stalwart.recovery.enable</option> requires <option>services.stalwart.package</option> to be at least version 0.16";
-      }
-      {
-        assertion = cfg.admin.enable -> since0_16;
-        message = "<option>services.stalwart.admin.enable</option> requires <option>services.stalwart.package</option> to be at least version 0.16";
-      }
-      {
-        assertion =
-          since0_16
-          || !(
-            (lib.hasAttrByPath [ "settings" "queue" ] cfg)
-            && (builtins.any (lib.hasAttrByPath [
-              "value"
-              "next-hop"
-            ]) (lib.attrsToList cfg.settings.queue))
-          );
-        message = ''
-          Stalwart deprecated `next-hop` in favor of "virtual queues" `queue.strategy.route` \
-          with v0.13.0 see [Outbound Strategy](https://stalw.art/docs/mta/outbound/strategy/#configuration) \
-          and [release announcement](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md#upgrading-from-v012x-and-v011x-to-v013x).
-        '';
-      }
-    ];
-
-    # Default config: all local
-    services.stalwart.settings =
-      if since0_16 then
-        {
-          "@type" = lib.mkDefault "RocksDb";
-          path = lib.mkDefault "${cfg.dataDir}/db";
-        }
-      else
-        {
-          tracer =
-            if pre2605 then
-              {
-                stdout = {
-                  type = lib.mkDefault "stdout";
-                  level = lib.mkDefault "info";
-                  ansi = lib.mkDefault false; # no colour markers to journald
-                  enable = lib.mkDefault true;
-                };
-              }
-            else
-              {
-                journal = {
-                  type = lib.mkDefault "journal";
-                  level = lib.mkDefault "info";
-                  enable = lib.mkDefault true;
-                };
-              };
-          store =
-            if useLegacyStorage then
-              {
-                # structured data in SQLite, blobs on filesystem
-                db.type = lib.mkDefault "sqlite";
-                db.path = lib.mkDefault "${cfg.dataDir}/data/index.sqlite3";
-                fs.type = lib.mkDefault "fs";
-                fs.path = lib.mkDefault "${cfg.dataDir}/data/blobs";
-              }
-            else
-              {
-                # everything in RocksDB
-                db.type = lib.mkDefault "rocksdb";
-                db.path = lib.mkDefault "${cfg.dataDir}/db";
-                db.compression = lib.mkDefault "lz4";
-              };
-          storage.data = lib.mkDefault "db";
-          storage.fts = lib.mkDefault "db";
-          storage.lookup = lib.mkDefault "db";
-          storage.blob = lib.mkDefault (if useLegacyStorage then "fs" else "db");
-          directory.internal.type = lib.mkDefault "internal";
-          directory.internal.store = lib.mkDefault "db";
-          storage.directory = lib.mkDefault "internal";
-          resolver.type = lib.mkDefault "system";
-          resolver.public-suffix = lib.mkDefault [
-            "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
-          ];
-          spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
-          webadmin =
-            let
-              hasHttpListener = builtins.any (listener: listener.protocol == "http") (
-                lib.attrValues (cfg.settings.server.listener or { })
-              );
-            in
-            {
-              path = "/var/cache/${stalwartIdentifier}";
-              resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
-            };
-        };
-
-    # This service stores a potentially large amount of data.
-    # Running it as a dynamic user would force chown to be run everytime the
-    # service is restarted on a potentially large number of files.
-    # That would cause unnecessary and unwanted delays.
-    users = {
-      groups = lib.mkIf (cfg.group == stalwartIdentifier) {
-        ${cfg.group} = { };
-      };
-      users = lib.mkIf (cfg.user == stalwartIdentifier) {
-        ${cfg.user} = {
-          isSystemUser = true;
-          inherit (cfg) group;
-        };
-      };
-    };
-
-    systemd.tmpfiles.settings."10-stalwart" = {
-      ${cfg.dataDir + (if useLegacyStorage then "/data/blobs" else "/db")}.d = {
-        user = cfg.user;
-        group = cfg.group;
-      };
-    };
-
-    systemd = {
-      services.stalwart = {
-        description = "Stalwart Server";
-        wantedBy = [ "multi-user.target" ];
-        after = [
-          "local-fs.target"
-          "network.target"
-        ];
-
-        # Upstream service config
-        serviceConfig = {
-          # 0.16.26 added sd-notify support, and we can make the service expect notifications
-          Type = if lib.versionAtLeast cfg.package.version "0.16.26" then "notify" else "simple";
-          LimitNOFILE = 65536;
-          KillMode = "process";
-          KillSignal = "SIGINT";
-          Restart = "on-failure";
-          RestartSec = 5;
-          SyslogIdentifier = stalwartIdentifier;
-
-          ExecStart =
-            let
-              env = lib.optionalString cfg.admin.enable "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`systemd-creds cat ${lib.escapeShellArg cfg.admin.username}`";
-              cmd = "${lib.getExe cfg.package} --config=${configFile}";
-            in
-            if since0_16 && cfg.admin.enable then
-              "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg "${env} ${cmd}"}"
-            else
-              cmd;
-          Environment =
-            lib.optionals since0_16 [
-              "STALWART_PUBLIC_URL=${cfg.url}"
-            ]
-            ++ lib.optionals cfg.recovery.enable [
-              "STALWART_RECOVERY_MODE=${toString cfg.recovery.enable}"
-              "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}"
-              "STALWART_RECOVERY_MODE_LOG_LEVEL=${cfg.recovery.logLevel}"
-            ];
-          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
-          LoadCredential =
-            let
-              # default credentials for the admin user, might be overridden by an explicitly configured cred in cfg.credentials
-              adminCreds = lib.optionalAttrs cfg.admin.enable { "${cfg.admin.username}" = cfg.admin.username; };
-            in
-            lib.mapAttrsToList (key: value: "${key}:${value}") (adminCreds // cfg.credentials);
-
-          ReadWritePaths = [
-            cfg.dataDir
-          ];
-          CacheDirectory = stalwartIdentifier;
-          StateDirectory = stalwartIdentifier;
-
-          # Upstream uses "stalwart" as the username since 0.12.0
-          User = cfg.user;
-          Group = cfg.group;
-
-          # Bind standard privileged ports
-          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
-
-          # Hardening
-          DeviceAllow = [ "" ];
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          PrivateDevices = true;
-          PrivateUsers = false; # incompatible with CAP_NET_BIND_SERVICE
-          ProcSubset = "pid";
-          PrivateTmp = true;
-          ProtectClock = true;
-          ProtectControlGroups = true;
-          ProtectHome = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectProc = "invisible";
-          ProtectSystem = "strict";
-          RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-            "AF_UNIX"
-          ];
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          SystemCallArchitectures = "native";
-          SystemCallFilter = [
-            "@system-service"
-            "~@privileged"
-          ];
-          UMask = "0077";
-        };
-        unitConfig.ConditionPathExists = [
-          "${configFile}"
-        ];
-      };
-    };
-
-    # Make admin commands available in the shell
-    environment.systemPackages = [ cfg.package ] ++ (lib.optional since0_16 pkgs.stalwart-cli);
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts =
-        let
-          parsePorts =
-            listeners:
-            let
-              parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
-              splitAddress = addr: lib.splitString ":" addr;
-              extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
-            in
-            map (address: extractPort address) (parseAddresses listeners);
-        in
-        if since0_16 then
-          if cfg.recovery.enable then
-            [ cfg.recovery.port ]
-          else if cfg.provision.enable then
-            parsePorts (cfg.provision.objects.NetworkListener.objects or [ ])
-          else
-            builtins.warn ''
-              <option>services.stalwart.openFirewall</option> is true, but Stalwart is neither:
-              - in recovery mode <option>services.stalwart.recovery.enable</option>.
-              - being provisioned by <option>services.stalwart.provision.enable</option>.
-              Ports cannot be automatically detected, so none will be opened.
-            '' [ ]
-        else
-          parsePorts (cfg.settings.server.listener or [ ]);
-    };
-  };
-
-  meta = {
-    maintainers = with lib.maintainers; [
-      happysalada
-      onny
-      norpol
-      hexstella
-    ];
-  };
-}
diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
new file mode 100644
index 000000000000..0cc7bc2adbf8
--- /dev/null
+++ b/nixos/modules/services/mail/stalwart/default.nix
@@ -0,0 +1,448 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.stalwart;
+
+  since0_16 = lib.versionAtLeast cfg.package.version "0.16";
+  configFormatName = if since0_16 then "json" else "toml";
+  configFormat = pkgs.formats.${configFormatName} { };
+  configFile = configFormat.generate "stalwart.${configFormatName}" cfg.settings;
+  useLegacyStorage = lib.versionOlder cfg.stateVersion "24.11";
+  pre2605 = lib.versionOlder cfg.stateVersion "26.05";
+  stalwartIdentifier = if pre2605 then "stalwart-mail" else "stalwart";
+  stalwartIdentifierText = ''if lib.versionOlder config.services.stalwart.stateVersion "26.05" then "stalwart-mail" else "stalwart"'';
+
+in
+{
+  imports = [
+    # since 0.12.0 (2025-05-26) release, upstream re-branded project to 'stalwart' due to inclusion of collaboration features (CalDAV, CardDAV, and WebDAV)
+    #  https://github.com/stalwartlabs/stalwart/releases/tag/v0.12.0
+    (lib.mkRenamedOptionModule [ "services" "stalwart-mail" ] [ "services" "stalwart" ])
+  ];
+  options.services.stalwart = {
+    enable = lib.mkEnableOption "the all-in-one collaboration and mail server, Stalwart";
+
+    stateVersion = lib.mkOption {
+      type = lib.types.str;
+      description = ''
+        The version of this module (=version of NixOS) when this module was first enabled on this particular machine, used to maintain compatibility with application data created on older versions of this module.
+
+        See {option}`system.stateVersion` for details on the NixOS-global equivalent to this option.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "stalwart" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open TCP firewall ports on all interfaces, which are specified in:
+        - {option}`services.stalwart.settings.server.listener` in v0.15
+        - {option}`services.stalwart.recovery.port` in v0.16+ if {option}`services.stalwart.recovery.enable`
+        - {option}`services.stalwart.provision.objects.NetworkListener.objects` in v0.16+ if {option}`services.stalwart.provision.enable`
+      '';
+    };
+
+    settings = lib.mkOption {
+      # previously this was `inherit (configFormat) type;`, however now the config format is dependent on the package version,
+      # choosing toml <0.16 and json >=0.16. thankfully, the `type` of the `json` format is identical to `toml` except the base value type is nullable
+      type = (pkgs.formats.json { }).type;
+      default = { };
+      description = ''
+        Configuration options for the Stalwart server.
+        See <https://stalw.art/docs/configuration> for available options.
+
+        By default, the module is configured to store everything locally.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/${stalwartIdentifier}";
+      defaultText = lib.literalExpression "/var/lib/\${${stalwartIdentifierText}}";
+      description = ''
+        Data directory for stalwart
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = stalwartIdentifier;
+      defaultText = lib.literalExpression stalwartIdentifierText;
+      description = ''
+        User ownership of service
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = stalwartIdentifier;
+      defaultText = lib.literalExpression stalwartIdentifierText;
+      description = ''
+        Group ownership of service
+      '';
+    };
+
+    url = lib.mkOption {
+      type = lib.types.str;
+      description = ''
+        The public URL of the instance.
+      '';
+    };
+
+    recovery = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to run in recovery mode, serving the web UI on `services.stalwart.recovery.port`.
+
+          See the Stalwart documentation section "[Recovery mode](https://stalw.art/docs/configuration/recovery-mode/)"
+          for details.
+        '';
+      };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8080;
+        description = ''
+          The port to serve the web UI on in bootstrap/recovery mode.
+        '';
+      };
+      logLevel = lib.mkOption {
+        type = lib.types.enum [
+          "error"
+          "warn"
+          "info"
+          "debug"
+          "trace"
+        ];
+        default = "info";
+        description = ''
+          The log level to be used in recovery mode.
+
+          See the Stalwart documentation on "[TracingLevel](https://stalw.art/docs/ref/object/log/#tracinglevel)" for details.
+        '';
+      };
+    };
+
+    admin = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to enable the fallback administrator.
+
+          This user is available in both recovery and production modes.
+        '';
+      };
+      username = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          The username of the fallback administrator used with {option}`admin.enable`.
+
+          For providing the user's password, a credential with an identifier matching the value of {option}`admin.username`
+          is required.
+
+          For it to be automatically used, it can be provided through one of systemd's lookup locations for systemd-credentials,
+          e.g. by creating the file `/run/credstore/fallback_admin`, containing the user's plain-text password.
+          See {manpage}`systemd.exec(5)` (section "CREDENTIALS") and {option}`credentials` for details.
+          Alternatively, configure the corresponding credential with a custom source path explicitly via {option}`credentials`
+          and ensure its key matches {option}`username`.
+        '';
+        example = "fallback_admin";
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      description = ''
+        Path to a file containing extra Stalwart environment variables in the systemd `EnvironmentFile` format.
+        Refer to the [documentation](https://stalw.art/docs/configuration/environment-variables/) for config options.
+
+        This can be used to pass basic config data to Stalwart without putting them in the Nix store.
+      '';
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/temporary-troubleshooting/stalwart-env";
+    };
+
+    credentials = lib.mkOption {
+      description = ''
+        Systemd credentials used to configure Stalwart secrets.
+
+        These secrets can be accessed in configuration values with
+        macros such as `%{file:/run/credentials/stalwart.service/VAR_NAME}%` on 0.15.x,
+        or `filePath` in `"@type" = "File"` secrets on 0.16+.
+
+        See {manpage}`systemd.exec(5)` (section "CREDENTIALS") for details.
+      '';
+      type = lib.types.attrsOf lib.types.path;
+      default = { };
+      example = {
+        fallback_admin = "/run/credstore/stalwart.fallback_admin_password";
+      };
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.recovery.enable -> since0_16;
+        message = "<option>services.stalwart.recovery.enable</option> requires <option>services.stalwart.package</option> to be at least version 0.16";
+      }
+      {
+        assertion = cfg.admin.enable -> since0_16;
+        message = "<option>services.stalwart.admin.enable</option> requires <option>services.stalwart.package</option> to be at least version 0.16";
+      }
+      {
+        assertion =
+          since0_16
+          || !(
+            (lib.hasAttrByPath [ "settings" "queue" ] cfg)
+            && (builtins.any (lib.hasAttrByPath [
+              "value"
+              "next-hop"
+            ]) (lib.attrsToList cfg.settings.queue))
+          );
+        message = ''
+          Stalwart deprecated `next-hop` in favor of "virtual queues" `queue.strategy.route` \
+          with v0.13.0 see [Outbound Strategy](https://stalw.art/docs/mta/outbound/strategy/#configuration) \
+          and [release announcement](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md#upgrading-from-v012x-and-v011x-to-v013x).
+        '';
+      }
+    ];
+
+    # Default config: all local
+    services.stalwart.settings =
+      if since0_16 then
+        {
+          "@type" = lib.mkDefault "RocksDb";
+          path = lib.mkDefault "${cfg.dataDir}/db";
+        }
+      else
+        {
+          tracer =
+            if pre2605 then
+              {
+                stdout = {
+                  type = lib.mkDefault "stdout";
+                  level = lib.mkDefault "info";
+                  ansi = lib.mkDefault false; # no colour markers to journald
+                  enable = lib.mkDefault true;
+                };
+              }
+            else
+              {
+                journal = {
+                  type = lib.mkDefault "journal";
+                  level = lib.mkDefault "info";
+                  enable = lib.mkDefault true;
+                };
+              };
+          store =
+            if useLegacyStorage then
+              {
+                # structured data in SQLite, blobs on filesystem
+                db.type = lib.mkDefault "sqlite";
+                db.path = lib.mkDefault "${cfg.dataDir}/data/index.sqlite3";
+                fs.type = lib.mkDefault "fs";
+                fs.path = lib.mkDefault "${cfg.dataDir}/data/blobs";
+              }
+            else
+              {
+                # everything in RocksDB
+                db.type = lib.mkDefault "rocksdb";
+                db.path = lib.mkDefault "${cfg.dataDir}/db";
+                db.compression = lib.mkDefault "lz4";
+              };
+          storage.data = lib.mkDefault "db";
+          storage.fts = lib.mkDefault "db";
+          storage.lookup = lib.mkDefault "db";
+          storage.blob = lib.mkDefault (if useLegacyStorage then "fs" else "db");
+          directory.internal.type = lib.mkDefault "internal";
+          directory.internal.store = lib.mkDefault "db";
+          storage.directory = lib.mkDefault "internal";
+          resolver.type = lib.mkDefault "system";
+          resolver.public-suffix = lib.mkDefault [
+            "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
+          ];
+          spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
+          webadmin =
+            let
+              hasHttpListener = builtins.any (listener: listener.protocol == "http") (
+                lib.attrValues (cfg.settings.server.listener or { })
+              );
+            in
+            {
+              path = "/var/cache/${stalwartIdentifier}";
+              resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
+            };
+        };
+
+    # This service stores a potentially large amount of data.
+    # Running it as a dynamic user would force chown to be run everytime the
+    # service is restarted on a potentially large number of files.
+    # That would cause unnecessary and unwanted delays.
+    users = {
+      groups = lib.mkIf (cfg.group == stalwartIdentifier) {
+        ${cfg.group} = { };
+      };
+      users = lib.mkIf (cfg.user == stalwartIdentifier) {
+        ${cfg.user} = {
+          isSystemUser = true;
+          inherit (cfg) group;
+        };
+      };
+    };
+
+    systemd.tmpfiles.settings."10-stalwart" = {
+      ${cfg.dataDir + (if useLegacyStorage then "/data/blobs" else "/db")}.d = {
+        user = cfg.user;
+        group = cfg.group;
+      };
+    };
+
+    systemd = {
+      services.stalwart = {
+        description = "Stalwart Server";
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "local-fs.target"
+          "network.target"
+        ];
+
+        # Upstream service config
+        serviceConfig = {
+          # 0.16.26 added sd-notify support, and we can make the service expect notifications
+          Type = if lib.versionAtLeast cfg.package.version "0.16.26" then "notify" else "simple";
+          LimitNOFILE = 65536;
+          KillMode = "process";
+          KillSignal = "SIGINT";
+          Restart = "on-failure";
+          RestartSec = 5;
+          SyslogIdentifier = stalwartIdentifier;
+
+          ExecStart =
+            let
+              env = lib.optionalString cfg.admin.enable "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`systemd-creds cat ${lib.escapeShellArg cfg.admin.username}`";
+              cmd = "${lib.getExe cfg.package} --config=${configFile}";
+            in
+            if since0_16 && cfg.admin.enable then
+              "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg "${env} ${cmd}"}"
+            else
+              cmd;
+          Environment =
+            lib.optionals since0_16 [
+              "STALWART_PUBLIC_URL=${cfg.url}"
+            ]
+            ++ lib.optionals cfg.recovery.enable [
+              "STALWART_RECOVERY_MODE=${toString cfg.recovery.enable}"
+              "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}"
+              "STALWART_RECOVERY_MODE_LOG_LEVEL=${cfg.recovery.logLevel}"
+            ];
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          LoadCredential =
+            let
+              # default credentials for the admin user, might be overridden by an explicitly configured cred in cfg.credentials
+              adminCreds = lib.optionalAttrs cfg.admin.enable { "${cfg.admin.username}" = cfg.admin.username; };
+            in
+            lib.mapAttrsToList (key: value: "${key}:${value}") (adminCreds // cfg.credentials);
+
+          ReadWritePaths = [
+            cfg.dataDir
+          ];
+          CacheDirectory = stalwartIdentifier;
+          StateDirectory = stalwartIdentifier;
+
+          # Upstream uses "stalwart" as the username since 0.12.0
+          User = cfg.user;
+          Group = cfg.group;
+
+          # Bind standard privileged ports
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+
+          # Hardening
+          DeviceAllow = [ "" ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          PrivateDevices = true;
+          PrivateUsers = false; # incompatible with CAP_NET_BIND_SERVICE
+          ProcSubset = "pid";
+          PrivateTmp = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+          ];
+          UMask = "0077";
+        };
+        unitConfig.ConditionPathExists = [
+          "${configFile}"
+        ];
+      };
+    };
+
+    # Make admin commands available in the shell
+    environment.systemPackages = [ cfg.package ] ++ (lib.optional since0_16 pkgs.stalwart-cli);
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts =
+        let
+          parsePorts =
+            listeners:
+            let
+              parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
+              splitAddress = addr: lib.splitString ":" addr;
+              extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
+            in
+            map (address: extractPort address) (parseAddresses listeners);
+        in
+        if since0_16 then
+          if cfg.recovery.enable then
+            [ cfg.recovery.port ]
+          else if cfg.provision.enable then
+            parsePorts (cfg.provision.objects.NetworkListener.objects or [ ])
+          else
+            builtins.warn ''
+              <option>services.stalwart.openFirewall</option> is true, but Stalwart is neither:
+              - in recovery mode <option>services.stalwart.recovery.enable</option>.
+              - being provisioned by <option>services.stalwart.provision.enable</option>.
+              Ports cannot be automatically detected, so none will be opened.
+            '' [ ]
+        else
+          parsePorts (cfg.settings.server.listener or [ ]);
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      happysalada
+      onny
+      norpol
+      hexstella
+    ];
+  };
+}
diff --git a/nixos/modules/services/mail/stalwart/provision-check-sort.lua b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
new file mode 100644
index 000000000000..b30960bbd033
--- /dev/null
+++ b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
@@ -0,0 +1,407 @@
+--[[--
+- open the `stalwart-cli apply` .ndjson input (arg #1) and stalwart json schema (path in arg #3)
+- recursively walk through all entries in the `stalwart-cli apply` plan and
+	- note down definitions of and references to IDs, resolving them when possible, building a dependency graph
+	- report any type errors
+	- report any ID references without a corresponding definition
+- if checking was successful, do a topological sort of the entries, ensuring definitions come before references
+- write to the output file (path in arg #2)
+--]]--
+
+-- startup
+local input, output_path, schema_path, should_reload = ...
+assert(input and output_path and schema_path, "missing args")
+should_reload = should_reload == "--reload"
+
+local json = require("dkjson")
+local json_object_mt = { __jsontype = "object" }
+
+-- friendly name for a given type
+local function nameof(ty)
+	if type(ty) == "string" then return ty
+	elseif ty == nil then return "(nil type)"
+	elseif ty == false then return "(server set)"
+	elseif ty.kind == "nullable" then return nameof(ty.of) .. "?"
+	elseif ty.kind == "prim" then
+		local fmt, min, max = ty.data.format, ty.data.min, ty.data.max
+		if fmt or min or max then
+			local segments = { ty.ty, "<" }
+			if fmt then table.insert(segments, fmt) end
+			if min or max then
+				if fmt then table.insert(segments, " ") end
+				if min then table.insert(segments, tostring(min)) end
+				table.insert(segments, "..")
+				if max then
+					table.insert(segments, "=")
+					table.insert(segments, tostring(max))
+				end
+			end
+			table.insert(segments, ">")
+			return table.concat(segments)
+		else return ty.ty end
+	elseif ty.kind == "ref" then return "id<" .. nameof(ty.of) .. ">"
+	elseif ty.kind == "list" then return "list<" .. nameof(ty.of) .. ">"
+	elseif ty.kind == "set" then return "set<" .. nameof(ty.of) .. ">"
+	elseif ty.kind == "map" then return "map<" .. nameof(ty.key) .. "," .. nameof(ty.val) .. ">"
+	elseif ty.kind == "obj" or ty.kind == "var" then return ty.name
+	elseif ty.kind == "enum" then return "enum<" .. ty.name .. ">" end
+end
+
+-- `type` specialized for json, since json.decode always sets metatables for tables so __jsontype is `array` or `object`
+local function jty(val)
+	if val == json.null then return "null" end
+	local meta = getmetatable(val)
+	return meta and meta.__jsontype or type(val)
+end
+
+local schema
+do
+	local fi = assert(io.open(schema_path), "failed to open schema file")
+	schema = json.decode((assert(fi:read("*a"), "failed to read schema file")))
+	assert(io.close(fi), "failed to close schema file")
+end
+
+-- take the schema and convert it into a more understandable form
+local dependencies = {}
+local behaviors = {}
+do
+	local seen = {}
+
+	local function nullable(of) return { kind = "nullable", of = of } end
+	local function prim(ty, data) return { kind = "prim", ty = ty, data = data } end
+	local function ref(of) return { kind = "ref", of = of } end
+	local function list(of, min) return { kind = "list", of = of, min } end
+	local function set(of, min) return { kind = "set", of = of, min } end
+	local function map(key, val) return { kind = "map", key = key, val = val } end
+	local function obj(name, fields) return { kind = "obj", name = name, fields = fields } end
+	local function var(name, variants) return { kind = "var", name = name, variants = variants } end
+	local function enum(name, variants) return { kind = "enum", name = name, variants = variants } end
+
+	-- remove the x: prefix
+	local function dex(name)
+		if name:sub(1, 2) == "x:" then return name:sub(3)
+		else return name end
+	end
+
+	local walk_schema
+
+	local function walk_ty(deps, ty)
+		local out
+		if ty.type == "boolean" or ty.type == "number" or ty.type == "string" then out = prim(ty.type, ty)
+		elseif ty.type == "utcDateTime" then out = prim("datetime")
+		elseif ty.type == "blobId" then out = prim("blob")
+		elseif ty.type == "objectId" then
+			out = ref(dex(ty.objectName))
+			table.insert(deps, out.of)
+		elseif ty.type == "object" then
+			walk_schema(deps, ty.objectName)
+			out = dex(ty.objectName)
+		elseif ty.type == "objectList" then
+			walk_schema(deps, ty.objectName)
+			out = list(dex(ty.objectName))
+		elseif ty.type == "map" then out = map(walk_ty(deps, ty.keyClass), walk_ty(deps, ty.valueClass))
+		elseif ty.type == "set" then out = set(walk_ty(deps, ty.class))
+		elseif ty.type == "enum" then
+			local variants = {}
+			for _, info in ipairs(schema.enums[ty.enumName] or {}) do variants[info.name] = true end
+			out = enum(dex(ty.enumName), variants)
+		end
+		if out and ty.nullable then return nullable(out) end
+		return out
+	end
+
+	function walk_schema(deps, name)
+		if seen[name] then return behaviors[dex(name)] end
+		seen[name] = true
+
+		local res
+
+		local sch = schema.schemas[name]
+		if sch.type == "single" then
+			local props = schema.fields[sch.schemaName].properties
+			local fields = {}
+			for key, prop in pairs(props) do
+				fields[key] = prop.update ~= "serverSet" and walk_ty(deps, prop.type) or false
+			end
+			res = obj(dex(name), fields)
+		elseif sch.type == "multiple" then
+			local variants = {}
+			for _, variant in ipairs(sch.variants) do
+				local data
+				if variant.schemaName then data = walk_schema(deps, variant.schemaName) end
+				if not data then data = obj(dex(variant.schemaName or variant.name), {}) end
+				data.fields["@type"] = prim("string", "discriminant")
+				variants[variant.name] = data
+			end
+			res = var(dex(name), variants)
+		end
+
+		behaviors[dex(name)] = res
+		return res
+	end
+
+	for name, info in pairs(schema.objects) do
+		if info.type == "object" or info.type == "singleton" then
+			local deps = {}
+			walk_schema(deps, name)
+			dependencies[dex(name)] = deps
+		end
+	end
+end
+
+-- recursively search through all the objects and find references
+local entries = {}
+local instances = {}
+do
+	local issues = 0
+
+	local defined = {}
+	local awaiting_definition = {}
+
+	-- ~fancy~ error printer
+	local ansi_red, ansi_grey, ansi_reset = "\27[0m\27[1;31m", "\27[0m\27[2;37m", "\27[0m"
+	local function err(parent, msg, ...)
+		print(("%s[error]%s %s %s// %s%s"):format(ansi_red, ansi_reset, msg:format(...), ansi_grey, parent, ansi_reset))
+		issues = issues + 1
+	end
+
+	-- helper to check for id referent type mismatches
+	local function check_id_ty_match(parent, id, got, expected)
+		local expected_variant
+		do
+			-- sometimes id referent types are like "Account/Group", which means they expect to get a group account, so we split that here
+			local pos = expected:find("/")
+			if pos then
+				expected_variant = expected:sub(pos + 1)
+				expected = expected:sub(1, pos - 1)
+			end
+		end
+
+		if got.ty ~= expected or (expected_variant and got.variant ~= expected_variant) then
+			err(
+				parent,
+				"id referent mismatch at `#%s`, expected `id<%s>`, got `id<%s>`",
+				id,
+				expected_variant and (expected .. "::" .. expected_variant) or expected,
+				got.variant and (got.ty .. "::" .. got.variant) or got.ty
+			)
+		end
+	end
+
+	-- main recursive walker, doing typechecking and finding id dependencies
+	local function recursearch(ty, val, parent)
+		local beh = ty
+		while type(beh) == "string" do beh = behaviors[beh] end
+		if beh == nil then return
+		elseif beh == false then err(parent, "cannot modify server-set property")
+		elseif beh.kind == "nullable" then
+			if val == json.null then return end
+			recursearch(beh.of, val, parent)
+		elseif beh.kind == "prim" then
+			if beh.ty == "boolean" and type(val) ~= "boolean" then err(parent, "expected `%s` to be a boolean (got `%s`)", nameof(beh), jty(val))
+			elseif beh.ty == "number" then
+				if type(val) ~= "number" then err(parent, "expected `%s` to be a number (got `%s`)", nameof(beh), jty(val))
+				else
+					if beh.data.min and val < beh.data.min then err(parent, "expected to be at least `%f`", beh.data.min) end
+					if beh.data.max and val > beh.data.max then err(parent, "expected to be at most `%f`", beh.data.max) end
+				end
+			elseif (beh.ty == "string" or beh.ty == "datetime" or beh.ty == "blob") and type(val) ~= "string" then err(parent, "expected `%s` to be a string (got `%s`)", nameof(beh), jty(val)) end
+		elseif beh.kind == "ref" then
+			if jty(val) ~= "string" then return err(parent, "expected `%s` to be a string (got `%s`)", nameof(beh), jty(val)) end
+			if val:sub(1, 1) == "#" then val = val:sub(2)
+			else err(parent, "missing `#` prefix for `Id<%s>`: `%s`", beh.of, val) end
+
+			print("ref " .. val .. " at " .. parent)
+
+			if defined[val] then
+				local def = defined[val]
+				check_id_ty_match(parent, val, def, beh.of)
+			else
+				local new = { ty = beh.of, parent = parent }
+				if awaiting_definition[val] then table.insert(awaiting_definition[val], new)
+				else awaiting_definition[val] = { new } end
+			end
+		elseif beh.kind == "list" then
+			if jty(val) ~= "array" then return err(parent, "expected `%s` to be an array of `%s` (got `%s`)", nameof(beh), beh.of, jty(val)) end
+			if beh.min and #val < beh.min then err(parent, "expected at least `%d` items", beh.min) end
+			-- if we don't do this, empty tables are encoded as arrays, which aren't valid
+			local new = setmetatable({}, json_object_mt)
+			for i, elem in ipairs(val) do
+				new[tostring(i - 1)] = recursearch(beh.of, elem, parent .. "[" .. i .. "]") or elem
+			end
+			return new
+		elseif beh.kind == "set" then
+			if jty(val) ~= "array" then return err(parent, "expected `%s` to be a unique array of `%s` (got `%s`)", nameof(beh), nameof(beh.of), jty(val)) end
+			if beh.min and #val < beh.min then err(parent, "expected at least `%d` items", beh.min) end
+			-- see above
+			local new = setmetatable({}, json_object_mt)
+			for i, elem in ipairs(val) do
+				local current = parent .. "[" .. i .. "]"
+				elem = recursearch(beh.of, elem, current) or elem
+				if new[elem] then err(current, "duplicate set key `%s`", elem) end
+				new[elem] = true
+			end
+			return new
+		elseif beh.kind == "map" then
+			if jty(val) ~= "object" then return err(parent, "expected `%s` to be an object mapping `%s` to `%s` (got `%s`)", nameof(beh), nameof(beh.key), nameof(beh.val), jty(val)) end
+			for k, v in pairs(val) do
+				recursearch(beh.key, k, parent .. "[key `" .. k .. "`]")
+				recursearch(beh.val, v, parent .. "[value for key `" .. k .. "`]")
+			end
+		elseif beh.kind == "obj" then
+			if jty(val) ~= "object" then return err(parent, "expected object `%s` to be an object (got `%s`)", nameof(beh), jty(val)) end
+			for k, v in pairs(val) do
+				local vty = beh.fields[k]
+				if not vty then return err(parent, "`%s` has unknown key `%s`", nameof(ty), k) end
+				val[k] = recursearch(vty, v, parent .. "." .. k) or v
+			end
+		elseif beh.kind == "var" then
+			if jty(val) ~= "object" then return err(parent, "expected multi-variant object `%s` to be an object (got `%s`)", nameof(beh), jty(val)) end
+			local discriminant = val["@type"]
+			if jty(discriminant) ~= "string" then return err(parent, "multi-variant object `%s` field `@type` must be a string (got `%s`)", nameof(beh), type(discriminant)) end
+			local vty = beh.variants[discriminant]
+			if not vty then return err(parent, "multi-variant type `%s` does not have variant `%s`", nameof(beh), discriminant) end
+			recursearch(vty, val, ("(%s as %s::%s)"):format(parent, beh.name, discriminant))
+		elseif beh.kind == "enum" then
+			if jty(val) ~= "string" then return err(parent, "expected enum `%s` to be a string (got `%s`)", nameof(beh), type(val)) end
+			if not beh.variants[val] then return err(parent, "enum `%s` does not have variant `%s`", nameof(beh), val) end
+		else error("internal: unknown beh kind: " .. beh.kind) end
+	end
+
+	print(input)
+	print("--- input json above ---")
+
+	-- go through each ndjson entry and start walking
+	local ln = 0
+	for line in input:gmatch("([^\n]+)") do
+		ln = ln + 1
+		local op = json.decode(line, 1, json.null)
+
+		if jty(op) ~= "object" then err("<line " .. ln .. ">", "expected line to be an object (got `%s`)", jty(op))
+		elseif jty(op["@type"]) ~= "string" then err("<line " .. ln .. ">", "expected `@type` field to be a string (got `%s`)", jty(op))
+		elseif jty(op.object) ~= "string" then err("<line " .. ln .. ">", "expected `object` field to be a string (got `%s`)", jty(op))
+		elseif jty(op.value) ~= "object" then err("<operation: " .. op["@type"] .. " " .. op.object .. ">", "expected `value` field to be an object (got `%s`)", jty(op.value))
+		elseif not behaviors[op.object] then err("<operation: " .. op["@type"] .. " " .. op.object .. ">", "unknown object type `%s`", op.object)
+		else
+			if op["@type"] == "update" then recursearch(op.object, op.value, "<" .. op.object .. ">")
+			else
+				local match_fields
+				if jty(op.matchOn) == "array" then
+					match_fields = op.matchOn
+					for _, field in ipairs(match_fields) do
+						-- quick and dirty way to trigger the condition
+						if type(field) ~= "string" then match_fields = nil end
+					end
+				end
+				if op.matchOn ~= nil and op.matchOn ~= json.null and op.matchOn ~= "*" and not match_fields then err("<operation: " .. op["@type"] .. " " .. op.object .. ">", "expected `matchOn` field to be null, \"*\", or an array of strings (got `%s`)", jty(op.matchOn)) end
+
+				-- ignore empty object sets in upsert operations, so stalwart-cli doesn't complain about them
+				if op["@type"] == "upsert" and not next(op.value) then goto continue end
+				for id, val in pairs(op.value) do
+					local parent = "<" .. op.object .. " #" .. id .. ">"
+					if match_fields then
+						for _, field in ipairs(match_fields) do
+							if val[field] == nil then err(parent, "match field `%s` missing", field) end
+						end
+					end
+					if defined[id] then err(parent, "duplicate id `%s` (other definition at <%s #%s>)", id, defined[id].op.object, id) end
+					print("define " .. id)
+					local entry = {
+						op = op,
+
+						ty = op.object,
+						variant = val["@type"],
+					}
+					defined[id] = entry
+					if awaiting_definition[id] then
+						for _, waiter in ipairs(awaiting_definition[id]) do
+							check_id_ty_match(waiter.parent, id, entry, waiter.ty)
+						end
+						awaiting_definition[id] = nil
+					end
+					recursearch(op.object, val, parent)
+				end
+
+				if op.scope ~= nil and op.scope ~= json.null then recursearch(op.object, op.scope, "<" .. op.object .. " scope>") end
+			end
+			table.insert(entries, op)
+			if not instances[op.object] then instances[op.object] = {} end
+			table.insert(instances[op.object], op)
+		end
+		::continue::
+	end
+
+	-- report any ids that went undefined
+	for id, waiters in pairs(awaiting_definition) do
+		for _, waiter in ipairs(waiters) do err(waiter.parent, "undefined id: %s", id) end
+	end
+
+	if issues > 0 then error(issues .. " issues were detected!") end
+end
+
+-- topo-sort the results, so dependencies come before their dependents
+local result = {}
+do
+	local seen = {}
+
+	local function visit(entry)
+		if seen[entry] then return end
+		seen[entry] = true
+
+		for _, dep in ipairs(dependencies[entry.object]) do
+			if instances[dep] then
+				for _, instance in ipairs(instances[dep]) do visit(instance) end
+			end
+		end
+
+		table.insert(result, entry)
+	end
+
+	for _, entry in ipairs(entries) do visit(entry) end
+end
+if should_reload then
+	table.insert(result, {
+		["@type"] = "create",
+		object = "Action",
+		value = {
+			reload = {
+				["@type"] = "ReloadSettings",
+			},
+		},
+	})
+	print("plan will reload stalwart")
+else print("plan will not reload stalwart") end
+
+-- collect every seen field and then sort them so we produce a consistent field ordering every time
+-- lua `pairs` returns keys in an implementation-defined (read: nondeterministic) order, so we're explicitly sorting them
+local field_order = {}
+do
+	local field_order_seen = {}
+
+	local function recurse_fields(val)
+		if type(val) ~= "table" then return end
+		if #val > 0 then
+			for _, v in pairs(val) do recurse_fields(v) end
+		else
+			for k, v in pairs(val) do
+				if not field_order_seen[k] then
+					field_order_seen[k] = true
+					table.insert(field_order, k)
+				end
+				recurse_fields(v)
+			end
+		end
+	end
+
+	for _, op in ipairs(result) do recurse_fields(op) end
+
+	table.sort(field_order)
+end
+
+-- write output to file
+local output = assert(io.open(output_path, "w"), "failed to open output file")
+for _, op in ipairs(result) do
+	assert(output:write(json.encode(op, { keyorder = field_order })), "failed to write output")
+	assert(output:write("\n"), "failed to write output")
+end
+assert(output:close(), "failed to close output file")
diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
new file mode 100644
index 000000000000..3f97b6db2ee1
--- /dev/null
+++ b/nixos/modules/services/mail/stalwart/provision.nix
@@ -0,0 +1,226 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.stalwart.provision;
+  stalwart = config.services.stalwart;
+in
+{
+  options.services.stalwart.provision = {
+    enable = lib.mkEnableOption "Stalwart Configuration Provisioning";
+    enterprise = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Allow enterprise-only settings";
+    };
+    package = lib.mkPackageOption pkgs "stalwart-cli" { };
+    reloadSettings = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Tell Stalwart to reload its settings when complete";
+    };
+    urls = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      description = "The URLs of the Stalwart instance to provision onto. If multiple URLs are specified, they will be cycled through until one succeeds.";
+    };
+    timeout = lib.mkOption {
+      type = lib.types.nullOr lib.types.numbers.positive;
+      default = null;
+      example = 300;
+      description = "Timeout after this many seconds.";
+    };
+
+    singletons = lib.mkOption {
+      type = lib.types.lazyAttrsOf lib.types.json;
+      description = "Singletons to configure.";
+      example = {
+        SystemSettings = {
+          defaultHostname = "mail.example.com";
+          defaultDomainId = "#mainDomain";
+        };
+      };
+    };
+    objects = lib.mkOption {
+      type = lib.types.lazyAttrsOf (
+        lib.types.submodule {
+          options = {
+            reconcile = lib.mkOption {
+              type = lib.types.bool;
+              description = ''
+                Whether to use the `reconcile` operation instead of `upsert`, deleting objects in this set that are not explicitly defined.
+                Read the [documentation](https://stalw.art/docs/management/cli/idempotent-plans/#reconciling-to-exact-state) for more information.
+              '';
+              default = false;
+            };
+
+            match = lib.mkOption {
+              type = lib.types.nullOr (lib.types.either (lib.types.listOf lib.types.str) lib.types.str);
+              apply = v: if lib.isList v then lib.uniqueStrings v else v;
+              description = ''
+                The fields to match on, a wildcard (`"*"`), or null.
+                Read the [documentation](https://stalw.art/docs/management/cli/idempotent-plans/#idempotent-re-runs) for more information.
+              '';
+              example = [ "name" ];
+              default = null;
+            };
+
+            scope = lib.mkOption {
+              type = lib.types.nullOr lib.types.json;
+              description = ''
+                Optional scope to restrict which objects this operation can affect.
+                Should be a partial value of the object type.
+                This is especially useful when `reconcile` is `true`, only objects that match the scope will be considered for deletion.
+                Read the [documentation](https://stalw.art/docs/management/cli/idempotent-plans/#scoping-an-operation-with-scope) for more information.
+              '';
+            };
+
+            objects = lib.mkOption {
+              type = lib.types.lazyAttrsOf lib.types.json;
+              description = "The objects in the set. Attribute names define IDs that can be referenced with `#name` elsewhere where an ID is expected.";
+            };
+          };
+        }
+      );
+      description = "Objects to configure.";
+      example = {
+        NetworkListener = {
+          reconcile = false;
+          match = [ "name" ];
+          objects = {
+            nl-mgmt = {
+              name = "management";
+              protocol = "http";
+              bind = [ "[::]:8080" ];
+            };
+            nl-inc = {
+              name = "incoming";
+              protocol = "submissions";
+              bind = [ "[::]:465" ];
+              implicitTls = true;
+            };
+          };
+        };
+        Domain = {
+          reconcile = true;
+          match = [ "name" ];
+          objects = {
+            mainDomain = {
+              name = "mail.example.com";
+              certificateManagement."@type" = "Manual";
+              dkimManagement."@type" = "Manual";
+              dnsManagement."@type" = "Manual";
+              subAddressing."@type" = "Enabled";
+            };
+          };
+        };
+      };
+    };
+
+    result = lib.mkOption {
+      readOnly = true;
+      type = lib.types.package;
+      description = "Read-only resulting sorted plan file.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    let
+      variant = type: value: { "@type" = type; } // value;
+
+      plans =
+        lib.mapAttrsToList (
+          name: value:
+          variant "update" {
+            object = name;
+            value = value;
+          }
+        ) cfg.singletons
+        ++ lib.mapAttrsToList (
+          name: value:
+          variant (if value.reconcile then "reconcile" else "upsert") {
+            object = name;
+            matchOn = value.match;
+            scope = value.scope;
+            value = value.objects;
+          }
+        ) cfg.objects;
+
+      unsorted = lib.concatMapStringsSep "\n" builtins.toJSON plans;
+
+      sorted =
+        pkgs.runCommand "stalwart-provision.ndjson"
+          {
+            nativeBuildInputs = with pkgs.lua52Packages; [
+              lua
+              dkjson
+            ];
+          }
+          ''
+            gzip -d ${stalwart.package.src}/resources/schema/${
+              if lib.versionAtLeast stalwart.package.version "1" && !cfg.enterprise then
+                "schema_oss"
+              else
+                "schema"
+            }.json.gz -c > ./schema.json
+            lua ${./provision-check-sort.lua} ${lib.escapeShellArg unsorted} $out ./schema.json ${lib.optionalString cfg.reloadSettings "--reload"}
+          '';
+    in
+    {
+      assertions = [
+        {
+          assertion = stalwart.enable;
+          message = "<option>services.stalwart.provision</option> requires <option>services.stalwart.enable</option> to be true";
+        }
+        {
+          assertion = stalwart.admin.enable;
+          message = "<option>services.stalwart.provision</option> requires <option>services.stalwart.admin.enable</option> to be true";
+        }
+        {
+          assertion = lib.versionAtLeast stalwart.package.version "0.16";
+          message = "<option>services.stalwart.provision</option> requires <option>services.stalwart.package</option> to be at least version 0.16";
+        }
+      ];
+
+      services.stalwart.provision.result = sorted;
+
+      systemd.services.stalwart-provision = {
+        description = "Stalwart Configuration Provisioning";
+        wantedBy = [ "multi-user.target" ];
+        partOf = [ "stalwart.service" ];
+        after = [ "stalwart.service" ];
+        bindsTo = [ "stalwart.service" ];
+        serviceConfig = {
+          Type = "oneshot";
+          LoadCredential = config.systemd.services.stalwart.serviceConfig.LoadCredential;
+          TimeoutSec = lib.mkIf (cfg.timeout != null) cfg.timeout;
+
+          # stalwart does not currently notify systemd that it has started
+          # see https://github.com/stalwartlabs/stalwart/pull/2383
+          ExecStart = pkgs.writeShellScript "stalwart-provision" ''
+            while :; do
+              for url in ${lib.join " " (map lib.escapeShellArg cfg.urls)}; do
+                if ${pkgs.curl}/bin/curl --fail $url/healthz/live &>/dev/null; then
+                  echo "connection to $url succeeded, attempting to provision onto it"
+                  STALWART_URL=$url STALWART_PASSWORD=`systemd-creds cat ${stalwart.admin.username}` ${lib.getExe cfg.package} apply --file ${sorted}
+                  exit
+                fi
+                sleep 0.25
+              done
+            done
+          '';
+          Environment = [
+            "STALWART_USER=${lib.escapeShellArg stalwart.admin.username}"
+          ];
+        };
+      };
+    }
+  );
+  meta = {
+    maintainers = with lib.maintainers; [
+      hexstella
+    ];
+  };
+}
