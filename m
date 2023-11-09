From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hercules-ci-agents: rewrite
Date: Thu, 09 Nov 2023 14:12:20 +0000
Message-ID: <266468.patch.41157d94cffe@nixpkgs.nixlore.dev>
In-Reply-To: <266468@nixpkgs.nixlore.dev>
References: <266468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266468/commits/41157d94cffee56d02baee83dbb93e3b9df34155
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hercules-ci-agent/common.nix              | 118 -------
 .../hercules-ci-agent/default.nix             | 227 +++++++------
 .../hercules-ci-agent/options.nix             |  62 ++++
 .../hercules-ci-agent/settings.nix            | 304 +++++++++---------
 .../hercules-ci-agent/default.nix             |   5 +-
 5 files changed, 355 insertions(+), 361 deletions(-)
 delete mode 100644 nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
 create mode 100644 nixos/modules/services/continuous-integration/hercules-ci-agent/options.nix

diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
deleted file mode 100644
index ea9b5ffbf43c..000000000000
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-/*
-
-  This file is for options that NixOS and nix-darwin have in common.
-
-  Platform-specific code is in the respective default.nix files.
-
-*/
-
-{ config, lib, options, pkgs, ... }:
-let
-  inherit (lib)
-    filterAttrs
-    literalExpression
-    mkIf
-    mkOption
-    mkRemovedOptionModule
-    mkRenamedOptionModule
-    types
-
-    ;
-
-  cfg = config.services.hercules-ci-agent;
-
-  inherit (import ./settings.nix { inherit pkgs lib; }) format settingsModule;
-
-in
-{
-  imports = [
-    (mkRenamedOptionModule [ "services" "hercules-ci-agent" "extraOptions" ] [ "services" "hercules-ci-agent" "settings" ])
-    (mkRenamedOptionModule [ "services" "hercules-ci-agent" "baseDirectory" ] [ "services" "hercules-ci-agent" "settings" "baseDirectory" ])
-    (mkRenamedOptionModule [ "services" "hercules-ci-agent" "concurrentTasks" ] [ "services" "hercules-ci-agent" "settings" "concurrentTasks" ])
-    (mkRemovedOptionModule [ "services" "hercules-ci-agent" "patchNix" ] "Nix versions packaged in this version of Nixpkgs don't need a patched nix-daemon to work correctly in Hercules CI Agent clusters.")
-  ];
-
-  options.services.hercules-ci-agent = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = lib.mdDoc ''
-        Enable to run Hercules CI Agent as a system service.
-
-        [Hercules CI](https://hercules-ci.com) is a
-        continuous integation service that is centered around Nix.
-
-        Support is available at [help@hercules-ci.com](mailto:help@hercules-ci.com).
-      '';
-    };
-    package = mkOption {
-      description = lib.mdDoc ''
-        Package containing the bin/hercules-ci-agent executable.
-      '';
-      type = types.package;
-      default = pkgs.hercules-ci-agent;
-      defaultText = literalExpression "pkgs.hercules-ci-agent";
-    };
-    settings = mkOption {
-      description = lib.mdDoc ''
-        These settings are written to the `agent.toml` file.
-
-        Not all settings are listed as options, can be set nonetheless.
-
-        For the exhaustive list of settings, see <https://docs.hercules-ci.com/hercules-ci/reference/agent-config/>.
-      '';
-      type = types.submoduleWith { modules = [ settingsModule ]; };
-    };
-
-    /*
-      Internal and/or computed values.
-
-      These are written as options instead of let binding to allow sharing with
-      default.nix on both NixOS and nix-darwin.
-    */
-    tomlFile = mkOption {
-      type = types.path;
-      internal = true;
-      defaultText = lib.literalMD "generated `hercules-ci-agent.toml`";
-      description = lib.mdDoc ''
-        The fully assembled config file.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    # Make sure that nix.extraOptions does not override trusted-users
-    assertions = [
-      {
-        assertion =
-          (cfg.settings.nixUserIsTrusted or false) ->
-          builtins.match ".*(^|\n)[ \t]*trusted-users[ \t]*=.*" config.nix.extraOptions == null;
-        message = ''
-          hercules-ci-agent: Please do not set `trusted-users` in `nix.extraOptions`.
-
-          The hercules-ci-agent module by default relies on `nix.settings.trusted-users`
-          to be effectful, but a line like `trusted-users = ...` in `nix.extraOptions`
-          will override the value set in `nix.settings.trusted-users`.
-
-          Instead of setting `trusted-users` in the `nix.extraOptions` string, you should
-          set an option with additive semantics, such as
-           - the NixOS option `nix.settings.trusted-users`, or
-           - the Nix option in the `extraOptions` string, `extra-trusted-users`
-        '';
-      }
-    ];
-    nix.extraOptions = ''
-      # A store path that was missing at first may well have finished building,
-      # even shortly after the previous lookup. This *also* applies to the daemon.
-      narinfo-cache-negative-ttl = 0
-    '';
-    services.hercules-ci-agent = {
-      tomlFile =
-        format.generate "hercules-ci-agent.toml" cfg.settings;
-      settings.config._module.args = {
-        packageOption = options.services.hercules-ci-agent.package;
-        inherit pkgs;
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
index ad26b5316dde..e1b14209dfbe 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
@@ -1,110 +1,149 @@
-/*
+{ config, lib, pkgs, ... }:
 
-  This file is for NixOS-specific options and configs.
+{
+  options = {
+    services.hercules-ci-agents = lib.mkOption {
+      default = { };
+      type = lib.types.attrsOf (lib.types.submodule (import ./options.nix { inherit config lib pkgs; }));
+      description = lib.mdDoc "Hercules CI Agent instances.";
+      example = {
+        agent1.enable = true;
 
-  Code that is shared with nix-darwin goes in common.nix.
+        agent2 = {
+          enable = true;
+          settings.labels.myMetadata = "agent2";
+        };
+      };
+    };
+  };
 
-*/
+  config =
+    let
+      forAllAgents = f: lib.mkMerge (lib.mapAttrsToList (name: agent: lib.mkIf agent.enable (f name agent)) config.services.hercules-ci-agents);
+    in
+    {
+      users = forAllAgents (name: agent: {
+        users.${agent.user} = {
+          inherit (agent) group;
+          description = "Hercules CI Agent system user for ${name}";
+          isSystemUser = true;
+          home = agent.settings.baseDirectory;
+          createHome = true;
+        };
+        groups.${agent.group} = { };
+      });
 
-{ pkgs, config, lib, ... }:
-let
-  inherit (lib) mkIf mkDefault;
+      systemd = forAllAgents (name: agent:
+        let
+          command = "${lib.getExe agent.package} --config ${agent.tomlFile}";
+          testCommand = "${command} --test-configuration";
+        in
+        {
+          services."hercules-ci-agent-${name}" = {
+            wantedBy = [ "multi-user.target" ]; #
+            after = [ "network-online.target" ];
+            wants = [ "network-online.target" ];
+            startLimitBurst = 30 * 1000000; # practically infinite
+            serviceConfig = {
+              User = agent.user;
+              Group = agent.group;
+              ExecStart = command;
+              ExecStartPre = testCommand;
+              Restart = "on-failure";
+              RestartSec = 120;
 
-  cfg = config.services.hercules-ci-agent;
+              # If a worker goes OOM, don't kill the main process. It needs to
+              # report the failure and it's unlikely to be part of the problem.
+              OOMPolicy = "continue";
 
-  command = "${cfg.package}/bin/hercules-ci-agent --config ${cfg.tomlFile}";
-  testCommand = "${command} --test-configuration";
+              # Work around excessive stack use by libstdc++ regex
+              # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86164
+              # A 256 MiB stack allows between 400 KiB and 1.5 MiB file to be matched by ".*".
+              LimitSTACK = 256 * 1024 * 1024;
 
-in
-{
-  imports = [
-    ./common.nix
-    (lib.mkRenamedOptionModule [ "services" "hercules-ci-agent" "user" ] [ "systemd" "services" "hercules-ci-agent" "serviceConfig" "User" ])
-  ];
+              # Hardening.
+              CapabilityBoundingSet = "";
+              AmbientCapabilities = "";
+              DeviceAllow = "";
+              LockPersonality = true;
+              NoNewPrivileges = true;
+              PrivateDevices = true;
+              PrivateMounts = true;
+              PrivateTmp = true;
+              PrivateUsers = true;
+              ProtectClock = true;
+              ProtectControlGroups = true;
+              ProtectHome = true;
+              ProtectSystem = "full";
+              ProtectProc = "invisible";
+              ProtectKernelModules = true;
+              RemoveIPC = true;
+              RestrictRealtime = true;
+              RestrictSUIDSGID = true;
+              SystemCallArchitectures = "native";
+              UMask = "0077";
+              SystemCallFilter = [ "~@reboot" ];
+              RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
+            };
+          };
 
-  config = mkIf cfg.enable {
-    systemd.services.hercules-ci-agent = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" ];
-      wants = [ "network-online.target" ];
-      path = [ config.nix.package ];
-      startLimitBurst = 30 * 1000000; # practically infinite
-      serviceConfig = {
-        User = "hercules-ci-agent";
-        ExecStart = command;
-        ExecStartPre = testCommand;
-        Restart = "on-failure";
-        RestartSec = 120;
+          # Changes in the secrets do not affect the unit in any way that would cause
+          # a restart, which is currently necessary to reload the secrets.
+          paths."hercules-ci-agent-${name}-restart-files" = {
+            wantedBy = [ "hercules-ci-agent-${name}.service" ];
+            pathConfig = {
+              Unit = "hercules-ci-agent-${name}-restarter.service";
+              PathChanged = [ agent.settings.clusterJoinTokenPath agent.settings.binaryCachesPath ];
+            };
+          };
 
-        # If a worker goes OOM, don't kill the main process. It needs to
-        # report the failure and it's unlikely to be part of the problem.
-        OOMPolicy = "continue";
+          services."hercules-ci-agent-restarter-${name}" = {
+            serviceConfig.Type = "oneshot";
+            script = ''
+              # Wait a bit, with the effect of bundling up file changes into a single
+              # run of this script and hopefully a single restart.
+              sleep 10
+              if systemctl is-active --quiet 'hercules-ci-agent-${name}.service'; then
+                if ${testCommand}; then
+              WorkingDirectory = agent.settings.b;
+                  systemctl restart 'hercules-ci-agent-${name}.service'
+                else
+                  echo 1>&2 'WARNING: Not restarting hercules-ci-agent-${name} because config is not valid at this time.'
+                fi
+              else
+                echo 1>&2 'Not restarting hercules-ci-agent-${name} despite config file update, because it is not already active.'
+              fi
+            '';
+          };
+        });
 
-        # Work around excessive stack use by libstdc++ regex
-        # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86164
-        # A 256 MiB stack allows between 400 KiB and 1.5 MiB file to be matched by ".*".
-        LimitSTACK = 256 * 1024 * 1024;
-      };
-    };
+      nix.settings = forAllAgents (_: agent: {
+        trusted-users = [ agent.user ];
+        # A store path that was missing at first may well have finished building,
+        # even shortly after the previous lookup. This *also* applies to the daemon.
+        narinfo-cache-negative-ttl = 0;
+      });
 
-    # Changes in the secrets do not affect the unit in any way that would cause
-    # a restart, which is currently necessary to reload the secrets.
-    systemd.paths.hercules-ci-agent-restart-files = {
-      wantedBy = [ "hercules-ci-agent.service" ];
-      pathConfig = {
-        Unit = "hercules-ci-agent-restarter.service";
-        PathChanged = [ cfg.settings.clusterJoinTokenPath cfg.settings.binaryCachesPath ];
-      };
-    };
-    systemd.services.hercules-ci-agent-restarter = {
-      serviceConfig.Type = "oneshot";
-      script = ''
-        # Wait a bit, with the effect of bundling up file changes into a single
-        # run of this script and hopefully a single restart.
-        sleep 10
-        if systemctl is-active --quiet hercules-ci-agent.service; then
-          if ${testCommand}; then
-            systemctl restart hercules-ci-agent.service
-          else
-            echo 1>&2 "WARNING: Not restarting agent because config is not valid at this time."
-          fi
-        else
-          echo 1>&2 "Not restarting hercules-ci-agent despite config file update, because it is not already active."
-        fi
-      '';
-    };
+      # Trusted user allows simplified configuration and better performance
+      # when operating in a cluster.
+      assertions = forAllAgents (_: agent: [
+        {
+          assertion = (agent.settings.nixUserIsTrusted or false) -> builtins.match ".*(^|\n)[ \t]*trusted-users[ \t]*=.*" config.nix.extraOptions == null;
+          message = ''
+            hercules-ci-agent: Please do not set `trusted-users` in `nix.extraOptions`.
 
-    # Trusted user allows simplified configuration and better performance
-    # when operating in a cluster.
-    nix.settings.trusted-users = [ config.systemd.services.hercules-ci-agent.serviceConfig.User ];
-    services.hercules-ci-agent = {
-      settings = {
-        nixUserIsTrusted = true;
-        labels =
-          let
-            mkIfNotNull = x: mkIf (x != null) x;
-          in
-          {
-            nixos.configurationRevision = mkIfNotNull config.system.configurationRevision;
-            nixos.release = config.system.nixos.release;
-            nixos.label = mkIfNotNull config.system.nixos.label;
-            nixos.codeName = config.system.nixos.codeName;
-            nixos.tags = config.system.nixos.tags;
-            nixos.systemName = mkIfNotNull config.system.name;
-          };
-      };
-    };
+            The hercules-ci-agent module by default relies on `nix.settings.trusted-users`
+            to be effectful, but a line like `trusted-users = ...` in `nix.extraOptions`
+            will override the value set in `nix.settings.trusted-users`.
 
-    users.users.hercules-ci-agent = {
-      home = cfg.settings.baseDirectory;
-      createHome = true;
-      group = "hercules-ci-agent";
-      description = "Hercules CI Agent system user";
-      isSystemUser = true;
+            Instead of setting `trusted-users` in the `nix.extraOptions` string, you should
+            set an option with additive semantics, such as
+             - the NixOS option `nix.settings.trusted-users`, or
+             - the Nix option in the `extraOptions` string, `extra-trusted-users`
+          '';
+        }
+      ]);
     };
 
-    users.groups.hercules-ci-agent = { };
-  };
-
-  meta.maintainers = [ lib.maintainers.roberth ];
+  meta.maintainers = with lib.maintainers; [ roberth kranzes ];
 }
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/options.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/options.nix
new file mode 100644
index 000000000000..351047a52f79
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/options.nix
@@ -0,0 +1,62 @@
+{ config, lib, pkgs, ... }:
+
+let
+  systemConfig = config;
+in
+{ config, name, ... }:
+let
+  inherit (lib) types;
+in
+{
+  options = {
+    enable = lib.mkEnableOption (lib.mdDoc ''
+      Hercules CI Agent as a system service.
+
+      [Hercules CI](https://hercules-ci.com) is a
+      continuous integation service that is centered around Nix.
+
+      Support is available at [help@hercules-ci.com](mailto:help@hercules-ci.com).
+    '');
+
+    package = lib.mkPackageOptionMD pkgs "hercules-ci-agent" { };
+
+    user = lib.mkOption {
+      type = types.str;
+      default = "hci-${name}";
+      description = lib.mdDoc "User account under which hercules-ci-agent runs.";
+      internal = true;
+    };
+
+    group = lib.mkOption {
+      type = types.str;
+      default = "hci-${name}";
+      description = lib.mdDoc "Group account under which hercules-ci-agent runs.";
+      internal = true;
+    };
+
+    settings = lib.mkOption {
+      type = types.submodule (import ./settings.nix { inherit systemConfig lib name pkgs; agent = config; });
+      default = { };
+      description = lib.mdDoc ''
+        These settings are written to the `agent.toml` file.
+
+        Not all settings are listed as options, can be set nonetheless.
+
+        For the exhaustive list of settings, see <https://docs.hercules-ci.com/hercules-ci/reference/agent-config/>.
+      '';
+    };
+
+    tomlFile = lib.mkOption {
+      type = types.path;
+      internal = true;
+      defaultText = lib.literalMD "generated `hercules-ci-agent-${name}.toml`";
+      description = lib.mdDoc ''
+        The fully assembled config file.
+      '';
+    };
+  };
+
+  config = {
+    tomlFile = (pkgs.formats.toml { }).generate "hercules-ci-agent-${name}.toml" config.settings;
+  };
+}
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix
index 8eb902313ee8..a7ee960b7a9d 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix
@@ -1,153 +1,163 @@
-# Not a module
-{ pkgs, lib }:
-let
-  inherit (lib)
-    types
-    literalExpression
-    mkOption
-    ;
+{ agent, systemConfig, lib, name, pkgs, ... }:
 
-  format = pkgs.formats.toml { };
+{ config, ... }:
 
-  settingsModule = { config, packageOption, pkgs, ... }: {
-    freeformType = format.type;
-    options = {
-      apiBaseUrl = mkOption {
-        description = lib.mdDoc ''
-          API base URL that the agent will connect to.
-
-          When using Hercules CI Enterprise, set this to the URL where your
-          Hercules CI server is reachable.
-        '';
-        type = types.str;
-        default = "https://hercules-ci.com";
-      };
-      baseDirectory = mkOption {
-        type = types.path;
-        default = "/var/lib/hercules-ci-agent";
-        description = lib.mdDoc ''
-          State directory (secrets, work directory, etc) for agent
-        '';
-      };
-      concurrentTasks = mkOption {
-        description = lib.mdDoc ''
-          Number of tasks to perform simultaneously.
-
-          A task is a single derivation build, an evaluation or an effect run.
-          At minimum, you need 2 concurrent tasks for `x86_64-linux`
-          in your cluster, to allow for import from derivation.
-
-          `concurrentTasks` can be around the CPU core count or lower if memory is
-          the bottleneck.
-
-          The optimal value depends on the resource consumption characteristics of your workload,
-          including memory usage and in-task parallelism. This is typically determined empirically.
-
-          When scaling, it is generally better to have a double-size machine than two machines,
-          because each split of resources causes inefficiencies; particularly with regards
-          to build latency because of extra downloads.
-        '';
-        type = types.either types.ints.positive (types.enum [ "auto" ]);
-        default = "auto";
-        defaultText = lib.literalMD ''
-          `"auto"`, meaning equal to the number of CPU cores.
-        '';
-      };
-      labels = mkOption {
-        description = lib.mdDoc ''
-          A key-value map of user data.
-
-          This data will be available to organization members in the dashboard and API.
-
-          The values can be of any TOML type that corresponds to a JSON type, but arrays
-          can not contain tables/objects due to limitations of the TOML library. Values
-          involving arrays of non-primitive types may not be representable currently.
-        '';
-        type = format.type;
-        defaultText = literalExpression ''
-          {
-            agent.source = "..."; # One of "nixpkgs", "flake", "override"
-            lib.version = "...";
-            pkgs.version = "...";
-          }
-        '';
-      };
-      workDirectory = mkOption {
-        description = lib.mdDoc ''
-          The directory in which temporary subdirectories are created for task state. This includes sources for Nix evaluation.
-        '';
-        type = types.path;
-        default = config.baseDirectory + "/work";
-        defaultText = literalExpression ''baseDirectory + "/work"'';
-      };
-      staticSecretsDirectory = mkOption {
-        description = lib.mdDoc ''
-          This is the default directory to look for statically configured secrets like `cluster-join-token.key`.
-
-          See also `clusterJoinTokenPath` and `binaryCachesPath` for fine-grained configuration.
-        '';
-        type = types.path;
-        default = config.baseDirectory + "/secrets";
-        defaultText = literalExpression ''baseDirectory + "/secrets"'';
-      };
-      clusterJoinTokenPath = mkOption {
-        description = lib.mdDoc ''
-          Location of the cluster-join-token.key file.
-
-          You can retrieve the contents of the file when creating a new agent via
-          <https://hercules-ci.com/dashboard>.
-
-          As this value is confidential, it should not be in the store, but
-          installed using other means, such as agenix, NixOps
-          `deployment.keys`, or manual installation.
-
-          The contents of the file are used for authentication between the agent and the API.
-        '';
-        type = types.path;
-        default = config.staticSecretsDirectory + "/cluster-join-token.key";
-        defaultText = literalExpression ''staticSecretsDirectory + "/cluster-join-token.key"'';
-      };
-      binaryCachesPath = mkOption {
-        description = lib.mdDoc ''
-          Path to a JSON file containing binary cache secret keys.
-
-          As these values are confidential, they should not be in the store, but
-          copied over using other means, such as agenix, NixOps
-          `deployment.keys`, or manual installation.
-
-          The format is described on <https://docs.hercules-ci.com/hercules-ci-agent/binary-caches-json/>.
-        '';
-        type = types.path;
-        default = config.staticSecretsDirectory + "/binary-caches.json";
-        defaultText = literalExpression ''staticSecretsDirectory + "/binary-caches.json"'';
-      };
-      secretsJsonPath = mkOption {
-        description = lib.mdDoc ''
-          Path to a JSON file containing secrets for effects.
-
-          As these values are confidential, they should not be in the store, but
-          copied over using other means, such as agenix, NixOps
-          `deployment.keys`, or manual installation.
-
-          The format is described on <https://docs.hercules-ci.com/hercules-ci-agent/secrets-json/>.
-        '';
-        type = types.path;
-        default = config.staticSecretsDirectory + "/secrets.json";
-        defaultText = literalExpression ''staticSecretsDirectory + "/secrets.json"'';
-      };
+let
+  inherit (lib) types;
+  format = pkgs.formats.toml { };
+in
+{
+  freeformType = format.type;
+  options = {
+    apiBaseUrl = lib.mkOption {
+      description = lib.mdDoc ''
+        API base URL that the agent will connect to.
+
+        When using Hercules CI Enterprise, set this to the URL where your
+        Hercules CI server is reachable.
+      '';
+      type = types.str;
+      default = "https://hercules-ci.com";
     };
-    config = {
-      labels = {
-        agent.source =
-          if packageOption.highestPrio == (lib.modules.mkOptionDefault { }).priority
-          then "nixpkgs"
-          else lib.mkOptionDefault "override";
-        pkgs.version = pkgs.lib.version;
-        lib.version = lib.version;
-      };
+    baseDirectory = lib.mkOption {
+      type = types.path;
+      default = "/var/lib/hercules-ci-agent-${name}";
+      description = lib.mdDoc ''
+        State directory (secrets, work directory, etc) for agent
+      '';
+    };
+    concurrentTasks = lib.mkOption {
+      description = lib.mdDoc ''
+        Number of tasks to perform simultaneously.
+
+        A task is a single derivation build, an evaluation or an effect run.
+        At minimum, you need 2 concurrent tasks for `x86_64-linux`
+        in your cluster, to allow for import from derivation.
+
+        `concurrentTasks` can be around the CPU core count or lower if memory is
+        the bottleneck.
+
+        The optimal value depends on the resource consumption characteristics of your workload,
+        including memory usage and in-task parallelism. This is typically determined empirically.
+
+        When scaling, it is generally better to have a double-size machine than two machines,
+        because each split of resources causes inefficiencies; particularly with regards
+        to build latency because of extra downloads.
+      '';
+      type = types.either types.ints.positive (types.enum [ "auto" ]);
+      default = "auto";
+      defaultText = lib.literalMD ''
+        `"auto"`, meaning equal to the number of CPU cores.
+      '';
+    };
+    labels = lib.mkOption {
+      description = lib.mdDoc ''
+        A key-value map of user data.
+
+        This data will be available to organization members in the dashboard and API.
+
+        The values can be of any TOML type that corresponds to a JSON type, but arrays
+        can not contain tables/objects due to limitations of the TOML library. Values
+        involving arrays of non-primitive types may not be representable currently.
+      '';
+      inherit (format) type;
+      defaultText = lib.literalExpression ''
+        {
+          agent.source = "..."; # One of "nixpkgs", "flake", "override"
+          lib.version = "...";
+          pkgs.version = "...";
+        }
+      '';
+    };
+    nixUserIsTrusted = lib.mkOption {
+      internal = true;
+      readOnly = true;
+      description = lib.mdDoc ''
+        Whether the agent's user should be considered trusted by Nix.
+      '';
+      type = types.bool;
+      default = lib.elem agent.user systemConfig.nix.settings.trusted-users;
+    };
+    workDirectory = lib.mkOption {
+      description = lib.mdDoc ''
+        The directory in which temporary subdirectories are created for task state. This includes sources for Nix evaluation.
+      '';
+      type = types.path;
+      default = config.baseDirectory + "/work";
+      defaultText = lib.literalExpression ''baseDirectory + "/work"'';
+    };
+    staticSecretsDirectory = lib.mkOption {
+      description = lib.mdDoc ''
+        This is the default directory to look for statically configured secrets like `cluster-join-token.key`.
+
+        See also `clusterJoinTokenPath` and `binaryCachesPath` for fine-grained configuration.
+      '';
+      type = types.path;
+      default = config.baseDirectory + "/secrets";
+      defaultText = lib.literalExpression ''baseDirectory + "/secrets"'';
+    };
+    clusterJoinTokenPath = lib.mkOption {
+      description = lib.mdDoc ''
+        Location of the cluster-join-token.key file.
+
+        You can retrieve the contents of the file when creating a new agent via
+        <https://hercules-ci.com/dashboard>.
+
+        As this value is confidential, it should not be in the store, but
+        installed using other means, such as agenix, NixOps
+        `deployment.keys`, or manual installation.
+
+        The contents of the file are used for authentication between the agent and the API.
+      '';
+      type = types.path;
+      default = config.staticSecretsDirectory + "/cluster-join-token.key";
+      defaultText = lib.literalExpression ''staticSecretsDirectory + "/cluster-join-token.key"'';
+    };
+    binaryCachesPath = lib.mkOption {
+      description = lib.mdDoc ''
+        Path to a JSON file containing binary cache secret keys.
+
+        As these values are confidential, they should not be in the store, but
+        copied over using other means, such as agenix, NixOps
+        `deployment.keys`, or manual installation.
+
+        The format is described on <https://docs.hercules-ci.com/hercules-ci-agent/binary-caches-json/>.
+      '';
+      type = types.path;
+      default = config.staticSecretsDirectory + "/binary-caches.json";
+      defaultText = lib.literalExpression ''staticSecretsDirectory + "/binary-caches.json"'';
+    };
+    secretsJsonPath = lib.mkOption {
+      description = lib.mdDoc ''
+        Path to a JSON file containing secrets for effects.
+
+        As these values are confidential, they should not be in the store, but
+        copied over using other means, such as agenix, NixOps
+        `deployment.keys`, or manual installation.
+
+        The format is described on <https://docs.hercules-ci.com/hercules-ci-agent/secrets-json/>.
+      '';
+      type = types.path;
+      default = config.staticSecretsDirectory + "/secrets.json";
+      defaultText = lib.literalExpression ''staticSecretsDirectory + "/secrets.json"'';
     };
   };
-in
-{
-  inherit format settingsModule;
+
+  config = {
+    labels =
+      let
+        mkIfNotNull = x: lib.mkIf (x != null) x;
+      in
+      {
+        nixos = {
+          inherit (systemConfig.system.nixos)
+            release
+            codeName
+            tags;
+          configurationRevision = mkIfNotNull systemConfig.system.configurationRevision;
+          label = mkIfNotNull systemConfig.system.nixos.label;
+          systemName = mkIfNotNull systemConfig.system.name;
+        };
+      };
+  };
 }
diff --git a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
index c5c52d29d3aa..c81b51a927ab 100644
--- a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
@@ -32,6 +32,7 @@ let
 in pkg.overrideAttrs (finalAttrs: o: {
     meta = o.meta // {
       position = toString ./default.nix + ":1";
+      mainProgram = "hercules-ci-agent";
     };
     passthru = o.passthru // {
       tests = {
@@ -44,7 +45,7 @@ in pkg.overrideAttrs (finalAttrs: o: {
         nixos-simple-config = (nixos {
           boot.loader.grub.enable = false;
           fileSystems."/".device = "bogus";
-          services.hercules-ci-agent.enable = true;
+          services.hercules-ci-agents."binted".enable = true;
           # Dummy value for testing only.
           system.stateVersion = lib.trivial.release; # TEST ONLY
         }).config.system.build.toplevel;
@@ -52,7 +53,7 @@ in pkg.overrideAttrs (finalAttrs: o: {
         nixos-many-options-config = (nixos ({ pkgs, ... }: {
           boot.loader.grub.enable = false;
           fileSystems."/".device = "bogus";
-          services.hercules-ci-agent = {
+          services.hercules-ci-agents."test" = {
             enable = true;
             package = pkgs.hercules-ci-agent;
             settings = {
