From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ngrok: init module
Date: Mon, 10 Jun 2024 12:07:47 +0000
Message-ID: <318779.patch.002f3a16561e@nixpkgs.nixlore.dev>
In-Reply-To: <318779@nixpkgs.nixlore.dev>
References: <318779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318779/commits/002f3a16561eac13a1eb7573affc714ffedc400a
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/ngrok.nix   | 144 ++++++++++++++++++
 3 files changed, 147 insertions(+)
 create mode 100644 nixos/modules/services/networking/ngrok.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index e645c06f109a..1340504228e8 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -14,6 +14,8 @@
 
 - [Quickwit](https://quickwit.io), sub-second search & analytics engine on cloud storage. Available as [services.quickwit](options.html#opt-services.quickwit).
 
+- [Ngrok](https://ngrok.com/), a globally distributed reverse proxy. Available as [services.ngrok](#opt-services.ngrok.enable).
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - `nginx` package no longer includes `gd` and `geoip` dependencies. For enabling it, override `nginx` package with the optionals `withImageFilter` and `withGeoIP`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 745dae2ef724..a946eb0ef63c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1097,6 +1097,7 @@
   ./services/networking/nftables.nix
   ./services/networking/nghttpx/default.nix
   ./services/networking/ngircd.nix
+  ./services/networking/ngrok.nix
   ./services/networking/nix-serve.nix
   ./services/networking/nix-store-gcs-proxy.nix
   ./services/networking/nixops-dns.nix
diff --git a/nixos/modules/services/networking/ngrok.nix b/nixos/modules/services/networking/ngrok.nix
new file mode 100644
index 000000000000..e03201c72b76
--- /dev/null
+++ b/nixos/modules/services/networking/ngrok.nix
@@ -0,0 +1,144 @@
+{ config, lib, pkgs, ... }:
+let
+  inherit (lib) options types mkIf optional optionalAttrs getExe;
+
+  name = "ngrok";
+  cfg = config.services.ngrok;
+
+  configFormat = pkgs.formats.yaml { };
+
+  configFileGenerated = configFormat.generate "ngrok-config.yml" cfg.config;
+
+  configFiles = builtins.concatStringsSep "," ((optional (cfg.config != { }) configFileGenerated) ++ cfg.extraConfigFiles);
+in
+{
+  ###### interface
+  options.services.ngrok = {
+    enable = options.mkEnableOption "Ngrok";
+
+    package = options.mkPackageOption pkgs name { };
+
+    user = options.mkOption {
+      type = types.str;
+      default = name;
+      description = "User account under which ngrok agent runs.";
+    };
+
+    group = options.mkOption {
+      type = types.str;
+      default = name;
+      description = "Group account under which ngrok agent runs.";
+    };
+
+    config = options.mkOption {
+      type = types.submodule {
+        freeformType = configFormat.type;
+      };
+
+      default = { };
+      description = ''
+        Config to pass to Ngrok agent.
+
+        See [documentation](https://ngrok.com/docs/agent/config/) for details.
+      '';
+
+      example = {
+        log = "stdout";
+        log_level = "info";
+        tunnels = {
+          website = {
+            addr = "localhost:8080";
+            schemes = [ "https" ];
+            proto = "http";
+            domain = "myapp.ngrok.dev";
+          };
+        };
+      };
+    };
+
+    extraConfigFiles = options.mkOption {
+      type = with types; listOf path;
+      default = [ ];
+      description = ''
+        Extra config files to inject **after** the declarative config.
+
+        See [documentation](https://ngrok.com/docs/agent/config/#config-file-merging) for details.
+      '';
+    };
+
+    startArguments = options.mkOption {
+      type = types.str;
+      default = "--all";
+      example = "web dev";
+      description = ''
+        Arguments & flags to pass to `ngrok start` command.
+        Can be used to start only specific tunnel(s), for example.
+
+        See [documentation](https://ngrok.com/docs/agent/cli/#ngrok-start) for details.
+      '';
+    };
+  };
+
+  ###### implementation
+  config = mkIf cfg.enable {
+    assertions = [{
+      assertion = cfg.config != { } || cfg.extraConfigFiles != [ ];
+      message = "At least one of `config`, `extraConfigFiles` must be specified.";
+    }];
+
+    users = {
+      users = optionalAttrs (cfg.user == name) {
+        ${name} = {
+          description = "Ngrok Agent User";
+          group = cfg.group;
+          home = "/var/lib/${name}";
+          isSystemUser = true;
+        };
+      };
+
+      groups = optionalAttrs (cfg.group == name) {
+        ${name} = { };
+      };
+    };
+
+    systemd.services.ngrok = {
+      description = "Ngrok reverse proxy";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      serviceConfig = {
+        ExecStart = "${getExe cfg.package} --config ${configFiles} start ${cfg.startArguments}";
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "always";
+        RestartSec = 15;
+        StateDirectory = name;
+        Type = "simple";
+
+        # Hardening
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+      };
+
+    };
+  };
+}
