From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trust-dns: rebrand as hickory-dns
Date: Fri, 20 Oct 2023 10:54:30 +0000
Message-ID: <262268.patch.30e7ecd8d921@nixpkgs.nixlore.dev>
In-Reply-To: <262268@nixpkgs.nixlore.dev>
References: <262268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262268/commits/30e7ecd8d921176a69d0b4a5dee688920bddd773
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   2 +-
 .../services/networking/hickory-dns.nix       | 185 ++++++++++++++++++
 .../modules/services/networking/trust-dns.nix | 176 -----------------
 pkgs/by-name/hi/hickory-dns/package.nix       |  33 ++++
 pkgs/servers/dns/trust-dns/default.nix        |  33 ----
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 8 files changed, 221 insertions(+), 213 deletions(-)
 create mode 100644 nixos/modules/services/networking/hickory-dns.nix
 delete mode 100644 nixos/modules/services/networking/trust-dns.nix
 create mode 100644 pkgs/by-name/hi/hickory-dns/package.nix
 delete mode 100644 pkgs/servers/dns/trust-dns/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index d74dc5b93cdd..defbd512d3a9 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -80,7 +80,7 @@
 
 - [pgBouncer](https://www.pgbouncer.org), a PostgreSQL connection pooler. Available as [services.pgbouncer](#opt-services.pgbouncer.enable).
 
-- [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up. Available as [services.trust-dns](#opt-services.trust-dns.enable).
+- [hickory-dns](https://hickory-dns.org/), a Rust based DNS server built to be safe and secure from the ground up. Available as [services.hickory-dns](#opt-services.hickory-dns.enable).
 
 - [osquery](https://www.osquery.io/), a SQL powered operating system instrumentation, monitoring, and analytics.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c248aa6f9767..b02af38a6ce9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -925,6 +925,7 @@
   ./services/networking/harmonia.nix
   ./services/networking/haproxy.nix
   ./services/networking/headscale.nix
+  ./services/networking/hickory-dns.nix
   ./services/networking/hostapd.nix
   ./services/networking/htpdate.nix
   ./services/networking/https-dns-proxy.nix
@@ -1092,7 +1093,6 @@
   ./services/networking/tox-node.nix
   ./services/networking/toxvpn.nix
   ./services/networking/trickster.nix
-  ./services/networking/trust-dns.nix
   ./services/networking/tvheadend.nix
   ./services/networking/twingate.nix
   ./services/networking/ucarp.nix
diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
new file mode 100644
index 000000000000..c5abc5b979c6
--- /dev/null
+++ b/nixos/modules/services/networking/hickory-dns.nix
@@ -0,0 +1,185 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.hickory-dns;
+  toml = pkgs.formats.toml { };
+
+  configFile = toml.generate "hickory-dns.toml" (
+    lib.filterAttrsRecursive (_: v: v != null) cfg.settings
+  );
+
+  zoneType = lib.types.submodule ({ config, ... }: {
+    options = with lib; {
+      zone = mkOption {
+        type = types.str;
+        description = mdDoc ''
+          Zone name, like "example.com", "localhost", or "0.0.127.in-addr.arpa".
+        '';
+      };
+      zone_type = mkOption {
+        type = types.enum [ "Primary" "Secondary" "Hint" "Forward" ];
+        default = "Primary";
+        description = mdDoc ''
+          One of:
+          - "Primary" (the master, authority for the zone).
+          - "Secondary" (the slave, replicated from the primary).
+          - "Hint" (a cached zone with recursive resolver abilities).
+          - "Forward" (a cached zone where all requests are forwarded to another resolver).
+
+          For more details about these zone types, consult the documentation for BIND,
+          though note that hickory-dns supports only a subset of BIND's zone types:
+          <https://bind9.readthedocs.io/en/v9_18_4/reference.html#type>
+        '';
+      };
+      file = mkOption {
+        type = types.either types.path types.str;
+        default = "${config.zone}.zone";
+        defaultText = literalExpression ''"''${config.zone}.zone"'';
+        description = mdDoc ''
+          Path to the .zone file.
+          If not fully-qualified, this path will be interpreted relative to the `directory` option.
+          If omitted, defaults to the value of the `zone` option suffixed with ".zone".
+        '';
+      };
+    };
+  });
+in
+{
+  meta.maintainers = with lib.maintainers; [ colinsane juaningan ];
+
+  imports = with lib; [
+    (mkRenamedOptionModule [ "services" "trust-dns" "enable" ] [ "services" "hickory-dns" "enable" ])
+    (mkRenamedOptionModule [ "services" "trust-dns" "package" ] [ "services" "hickory-dns" "package" ])
+    (mkRenamedOptionModule [ "services" "trust-dns" "settings" ] [ "services" "hickory-dns" "settings" ])
+    (mkRenamedOptionModule [ "services" "trust-dns" "quiet" ] [ "services" "hickory-dns" "quiet" ])
+    (mkRenamedOptionModule [ "services" "trust-dns" "debug" ] [ "services" "hickory-dns" "debug" ])
+  ];
+
+  options = {
+    services.hickory-dns = with lib; {
+      enable = mkEnableOption (lib.mdDoc "hickory-dns");
+      package = mkOption {
+        type = types.package;
+        default = pkgs.hickory-dns;
+        defaultText = "pkgs.hickory-dns";
+        description = mdDoc ''
+          Hickory-dns package to use.
+          Only `bin/hickory-dns` need be provided: the other hickory-dns utilities (client and resolver) are not needed.
+        '';
+      };
+      quiet = mkOption {
+        type = types.bool;
+        default = false;
+        description = mdDoc ''
+          Log ERROR level messages only.
+          This option is mutually exclusive with the `debug` option.
+          If neither `quiet` nor `debug` are enabled, logging defaults to the INFO level.
+        '';
+      };
+      debug = mkOption {
+        type = types.bool;
+        default = false;
+        description = mdDoc ''
+          Log DEBUG, INFO, WARN and ERROR messages.
+          This option is mutually exclusive with the `debug` option.
+          If neither `quiet` nor `debug` are enabled, logging defaults to the INFO level.
+        '';
+      };
+      settings = mkOption {
+        description = lib.mdDoc ''
+          Settings for hickory-dns. The options enumerated here are not exhaustive.
+          Refer to upstream documentation for all available options:
+          - [Example settings](https://github.com/hickory-dns/hickory-dns/blob/main/tests/test-data/test_configs/example.toml)
+        '';
+        type = types.submodule {
+          freeformType = toml.type;
+          options = {
+            listen_addrs_ipv4 = mkOption {
+              type = types.listOf types.str;
+              default = [ "0.0.0.0" ];
+              description = mdDoc ''
+              List of ipv4 addresses on which to listen for DNS queries.
+              '';
+            };
+            listen_addrs_ipv6 = mkOption {
+              type = types.listOf types.str;
+              default = lib.optional config.networking.enableIPv6 "::0";
+              defaultText = literalExpression ''lib.optional config.networking.enableIPv6 "::0"'';
+              description = mdDoc ''
+                List of ipv6 addresses on which to listen for DNS queries.
+              '';
+            };
+            listen_port = mkOption {
+              type = types.port;
+              default = 53;
+              description = mdDoc ''
+                Port to listen on (applies to all listen addresses).
+              '';
+            };
+            directory = mkOption {
+              type = types.str;
+              default = "/var/lib/hickory-dns";
+              description = mdDoc ''
+                The directory in which hickory-dns should look for .zone files,
+                whenever zones aren't specified by absolute path.
+              '';
+            };
+            zones = mkOption {
+              description = mdDoc "List of zones to serve.";
+              default = {};
+              type = types.listOf (types.coercedTo types.str (zone: { inherit zone; }) zoneType);
+            };
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.hickory-dns = {
+      description = "hickory-dns Domain Name Server";
+      unitConfig.Documentation = "https://hickory-dns.org/";
+      serviceConfig = {
+        ExecStart =
+        let
+          flags =  (lib.optional cfg.debug "--debug") ++ (lib.optional cfg.quiet "--quiet");
+          flagsStr = builtins.concatStringsSep " " flags;
+        in ''
+          ${cfg.package}/bin/hickory-dns --config ${configFile} ${flagsStr}
+        '';
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = "10s";
+        DynamicUser = true;
+
+        StateDirectory = "hickory-dns";
+        ReadWritePaths = [ cfg.settings.directory ];
+
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "full";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [ "AF_INET AF_INET6" ];
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
+      };
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
deleted file mode 100644
index 4196d124a2ab..000000000000
--- a/nixos/modules/services/networking/trust-dns.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{ config, lib, pkgs, ... }:
-let
-  cfg = config.services.trust-dns;
-  toml = pkgs.formats.toml { };
-
-  configFile = toml.generate "trust-dns.toml" (
-    lib.filterAttrsRecursive (_: v: v != null) cfg.settings
-  );
-
-  zoneType = lib.types.submodule ({ config, ... }: {
-    options = with lib; {
-      zone = mkOption {
-        type = types.str;
-        description = mdDoc ''
-          Zone name, like "example.com", "localhost", or "0.0.127.in-addr.arpa".
-        '';
-      };
-      zone_type = mkOption {
-        type = types.enum [ "Primary" "Secondary" "Hint" "Forward" ];
-        default = "Primary";
-        description = mdDoc ''
-          One of:
-          - "Primary" (the master, authority for the zone).
-          - "Secondary" (the slave, replicated from the primary).
-          - "Hint" (a cached zone with recursive resolver abilities).
-          - "Forward" (a cached zone where all requests are forwarded to another resolver).
-
-          For more details about these zone types, consult the documentation for BIND,
-          though note that trust-dns supports only a subset of BIND's zone types:
-          <https://bind9.readthedocs.io/en/v9_18_4/reference.html#type>
-        '';
-      };
-      file = mkOption {
-        type = types.either types.path types.str;
-        default = "${config.zone}.zone";
-        defaultText = literalExpression ''"''${config.zone}.zone"'';
-        description = mdDoc ''
-          Path to the .zone file.
-          If not fully-qualified, this path will be interpreted relative to the `directory` option.
-          If omitted, defaults to the value of the `zone` option suffixed with ".zone".
-        '';
-      };
-    };
-  });
-in
-{
-  meta.maintainers = with lib.maintainers; [ colinsane ];
-  options = {
-    services.trust-dns = with lib; {
-      enable = mkEnableOption (lib.mdDoc "trust-dns");
-      package = mkOption {
-        type = types.package;
-        default = pkgs.trust-dns;
-        defaultText = "pkgs.trust-dns";
-        description = mdDoc ''
-          Trust-dns package to use.
-          Only `bin/trust-dns` need be provided: the other trust-dns utilities (client and resolver) are not needed.
-        '';
-      };
-      quiet = mkOption {
-        type = types.bool;
-        default = false;
-        description = mdDoc ''
-          Log ERROR level messages only.
-          This option is mutually exclusive with the `debug` option.
-          If neither `quiet` nor `debug` are enabled, logging defaults to the INFO level.
-        '';
-      };
-      debug = mkOption {
-        type = types.bool;
-        default = false;
-        description = mdDoc ''
-          Log DEBUG, INFO, WARN and ERROR messages.
-          This option is mutually exclusive with the `debug` option.
-          If neither `quiet` nor `debug` are enabled, logging defaults to the INFO level.
-        '';
-      };
-      settings = mkOption {
-        description = lib.mdDoc ''
-          Settings for trust-dns. The options enumerated here are not exhaustive.
-          Refer to upstream documentation for all available options:
-          - [Example settings](https://github.com/bluejekyll/trust-dns/blob/main/tests/test-data/test_configs/example.toml)
-        '';
-        type = types.submodule {
-          freeformType = toml.type;
-          options = {
-            listen_addrs_ipv4 = mkOption {
-              type = types.listOf types.str;
-              default = [ "0.0.0.0" ];
-              description = mdDoc ''
-              List of ipv4 addresses on which to listen for DNS queries.
-              '';
-            };
-            listen_addrs_ipv6 = mkOption {
-              type = types.listOf types.str;
-              default = lib.optional config.networking.enableIPv6 "::0";
-              defaultText = literalExpression ''lib.optional config.networking.enableIPv6 "::0"'';
-              description = mdDoc ''
-                List of ipv6 addresses on which to listen for DNS queries.
-              '';
-            };
-            listen_port = mkOption {
-              type = types.port;
-              default = 53;
-              description = mdDoc ''
-                Port to listen on (applies to all listen addresses).
-              '';
-            };
-            directory = mkOption {
-              type = types.str;
-              default = "/var/lib/trust-dns";
-              description = mdDoc ''
-                The directory in which trust-dns should look for .zone files,
-                whenever zones aren't specified by absolute path.
-              '';
-            };
-            zones = mkOption {
-              description = mdDoc "List of zones to serve.";
-              default = {};
-              type = types.listOf (types.coercedTo types.str (zone: { inherit zone; }) zoneType);
-            };
-          };
-        };
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.trust-dns = {
-      description = "trust-dns Domain Name Server";
-      unitConfig.Documentation = "https://trust-dns.org/";
-      serviceConfig = {
-        ExecStart =
-        let
-          flags =  (lib.optional cfg.debug "--debug") ++ (lib.optional cfg.quiet "--quiet");
-          flagsStr = builtins.concatStringsSep " " flags;
-        in ''
-          ${cfg.package}/bin/trust-dns --config ${configFile} ${flagsStr}
-        '';
-        Type = "simple";
-        Restart = "on-failure";
-        RestartSec = "10s";
-        DynamicUser = true;
-
-        StateDirectory = "trust-dns";
-        ReadWritePaths = [ cfg.settings.directory ];
-
-        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        ProtectSystem = "full";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [ "AF_INET AF_INET6" ];
-        RestrictNamespaces = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
-      };
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-    };
-  };
-}
diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
new file mode 100644
index 000000000000..4faba7d9a6c3
--- /dev/null
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, fetchFromGitHub
+, openssl
+, pkg-config
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hickory-dns";
+  version = "0.23.0";
+
+  src = fetchFromGitHub {
+    owner = "hickory-dns";
+    repo = "hickory-dns";
+    rev = "v${version}";
+    sha256 = "sha256-CfFEhZEk1Z7VG0n8EvyQwHvZIOEES5GKpm5tMeqhRVY=";
+  };
+  cargoHash = "sha256-fQKQa2g0sclFjJSTl5CN37Pzh5CfY5lY+npNFAzOZ9w=";
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  # tests expect internet connectivity to query real nameservers like 8.8.8.8
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Rust based DNS client, server, and resolver";
+    homepage = "https://hickory-dns.org/";
+    maintainers = with maintainers; [ colinsane juaningan ];
+    platforms = platforms.linux;
+    license = with licenses; [ asl20 mit ];
+  };
+}
diff --git a/pkgs/servers/dns/trust-dns/default.nix b/pkgs/servers/dns/trust-dns/default.nix
deleted file mode 100644
index 88280cf51877..000000000000
--- a/pkgs/servers/dns/trust-dns/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, fetchFromGitHub
-, openssl
-, pkg-config
-, rustPlatform
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "trust-dns";
-  version = "0.23.0";
-
-  src = fetchFromGitHub {
-    owner = "bluejekyll";
-    repo = "trust-dns";
-    rev = "v${version}";
-    sha256 = "sha256-CfFEhZEk1Z7VG0n8EvyQwHvZIOEES5GKpm5tMeqhRVY=";
-  };
-  cargoHash = "sha256-jmow/jtdbuKFovXWA5xbgM67iJmkwP35hiOivIJ5JdM=";
-
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
-
-  # tests expect internet connectivity to query real nameservers like 8.8.8.8
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A Rust based DNS client, server, and resolver";
-    homepage = "https://trust-dns.org/";
-    maintainers = with maintainers; [ colinsane ];
-    platforms = platforms.linux;
-    license = with licenses; [ asl20 mit ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8f151e6610dc..e2a1c0da5987 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -874,6 +874,7 @@ mapAliases ({
   tokodon = plasma5Packages.tokodon;
   tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
   transfig = fig2dev; # Added 2022-02-15
+  trust-dns = hickory-dns; # Added 2023-10-20
   trustedGrub = throw "trustedGrub has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
   trustedGrub-for-HP = throw "trustedGrub-for-HP has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
   tvbrowser-bin = tvbrowser; # Added 2023-03-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 365bde606773..3861c76c9fe6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28822,8 +28822,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  trust-dns = callPackage ../servers/dns/trust-dns { };
-
   trustymail = callPackage ../tools/security/trustymail { };
 
   tunctl = callPackage ../os-specific/linux/tunctl { };
