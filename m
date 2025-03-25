From: "akotro" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spacetimedb: init module
Date: Tue, 25 Mar 2025 21:17:37 +0000
Message-ID: <393205.patch.bc447f2c701b@nixpkgs.nixlore.dev>
In-Reply-To: <393205@nixpkgs.nixlore.dev>
References: <393205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393205/commits/bc447f2c701b4267a2c4a8d99b7093987d597f6e
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/databases/spacetimedb.nix        | 236 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/spacetimedb.nix                   |  64 +++++
 pkgs/by-name/sp/spacetimedb/package.nix       |   5 +
 5 files changed, 307 insertions(+)
 create mode 100644 nixos/modules/services/databases/spacetimedb.nix
 create mode 100644 nixos/tests/spacetimedb.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9507f4472eb9..70979b530be0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -536,6 +536,7 @@
   ./services/databases/postgrest.nix
   ./services/databases/redis.nix
   ./services/databases/rethinkdb.nix
+  ./services/databases/spacetimedb.nix
   ./services/databases/surrealdb.nix
   ./services/databases/tigerbeetle.nix
   ./services/databases/victorialogs.nix
diff --git a/nixos/modules/services/databases/spacetimedb.nix b/nixos/modules/services/databases/spacetimedb.nix
new file mode 100644
index 000000000000..be3358b461d9
--- /dev/null
+++ b/nixos/modules/services/databases/spacetimedb.nix
@@ -0,0 +1,236 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.spacetimedb;
+
+  listenAddr = "${cfg.server.bindAddress}:${toString cfg.server.port}";
+
+  executable = "${lib.getExe cfg.package} --root-dir=${cfg.rootDir} start --listen-addr='${listenAddr}' ${lib.optionalString cfg.server.enableTracy "--enable-tracy"} ${
+    lib.optionalString (
+      cfg.server.jwtPublicKeyPath != null
+    ) "--jwt-pub-key-path=${cfg.server.jwtPublicKeyPath}"
+  } ${
+    lib.optionalString (
+      cfg.server.jwtPrivateKeyPath != null
+    ) "--jwt-priv-key-path=${cfg.server.jwtPrivateKeyPath}"
+  } ${lib.optionalString cfg.server.inMemory "--in-memory"}";
+in
+{
+  options.services.spacetimedb = {
+    enable = lib.mkEnableOption "spacetimedb";
+
+    package = lib.mkPackageOption pkgs "spacetimedb" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "spacetimedb";
+      description = "The user to run SpacetimeDB as.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "spacetimedb";
+      description = "The group to run SpacetimeDB as.";
+    };
+
+    rootDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/spacetime";
+      description = "The root directory for SpacetimeDB.";
+    };
+
+    openFirewall = lib.mkEnableOption "" // {
+      description = "Whether to open the firewall for the SpacetimeDB server.";
+    };
+
+    server = {
+      bindAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = "The address to listen on";
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 3000;
+        description = "The port to listen on.";
+      };
+
+      enableTracy = lib.mkEnableOption "tracy profiling";
+
+      jwtPublicKeyPath = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = "The path to the public jwt key for verifying identities";
+      };
+
+      jwtPrivateKeyPath = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = "The path to the private jwt key for issuing identities";
+      };
+
+      inMemory = lib.mkEnableOption "" // {
+        description = "If enabled the database will run entirely in memory. After the process exits, all data will be lost.";
+      };
+    };
+
+    nginx = {
+      enable = lib.mkEnableOption "Nginx";
+
+      domain = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          The domain used by the nginx virtualHost.
+        '';
+      };
+
+      forceSSL = lib.mkEnableOption "" // {
+        description = "Whether to force the use of SSL.";
+      };
+
+      useACMEHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          A host of an existing Let's Encrypt certificate to use.
+
+          *Note that this still requires services.spacetimedb.nginx.domain to be set.
+        '';
+      };
+
+      restrictPublish = lib.mkEnableOption "" // {
+        description = "Whether to restrict the publish database route to local connections.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !cfg.nginx.enable || (cfg.nginx.domain != null);
+        message = "To use services.spacetimedb.nginx, you need to set services.spacetimedb.nginx.domain";
+      }
+    ];
+
+    users.groups = lib.mkIf (cfg.group == "spacetimedb") { spacetimedb = { }; };
+
+    users.users = lib.mkIf (cfg.user == "spacetimedb") {
+      spacetimedb = {
+        group = cfg.group;
+        home = cfg.rootDir;
+        description = "SpacetimeDB Daemon user";
+        isSystemUser = true;
+      };
+    };
+
+    systemd.tmpfiles.settings."10-spacetimedb" = {
+      ${cfg.rootDir}.d = {
+        inherit (cfg) user group;
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.spacetimedb = {
+      description = "SpacetimeDB Server";
+
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      unitConfig.RequiresMountsFor = cfg.rootDir;
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+
+        Type = "simple";
+        ExecStart = executable;
+        Restart = "always";
+        RestartSec = "15";
+
+        WorkingDirectory = cfg.rootDir;
+
+        # Capabilities
+        CapabilityBoundingSet = "";
+
+        # Security
+        NoNewPrivileges = true;
+
+        # Filesystem Protection
+        ProtectSystem = "full";
+        ProtectHome = true;
+        PrivateTmp = true;
+
+        # Device and System Protection
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+
+        # Network Restriction
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+
+        # Security Hardening
+        LockPersonality = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        PrivateMounts = true;
+
+        # System Call Filtering
+        SystemCallArchitectures = "native";
+      };
+    };
+
+    services.nginx = lib.mkIf cfg.nginx.enable {
+      enable = true;
+      recommendedTlsSettings = true;
+      recommendedOptimisation = true;
+      recommendedGzipSettings = true;
+
+      virtualHosts.${cfg.nginx.domain} = {
+        forceSSL = cfg.nginx.forceSSL;
+
+        enableACME = lib.mkDefault (cfg.nginx.forceSSL && cfg.nginx.useACMEHost == null);
+        useACMEHost = cfg.nginx.useACMEHost;
+
+        locations = {
+          "/" = {
+            proxyPass = "http://${listenAddr}";
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+          };
+
+          "/v1/publish" = lib.mkIf cfg.nginx.restrictPublish {
+            proxyPass = "http://${listenAddr}";
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+
+            extraConfig = ''
+              allow 127.0.0.1;
+              deny all;
+            '';
+          };
+        };
+      };
+    };
+  };
+
+  meta.maintainers = [
+    lib.maintainers.akotro
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c0d43a9bea5a..42843b8a257d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1368,6 +1368,7 @@ in
   sonarr = runTest ./sonarr.nix;
   sonic-server = runTest ./sonic-server.nix;
   spacecookie = runTest ./spacecookie.nix;
+  spacetimedb = handleTest ./spacetimedb.nix { };
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark { };
   spiped = runTest ./spiped.nix;
   sqlite3-to-mysql = runTest ./sqlite3-to-mysql.nix;
diff --git a/nixos/tests/spacetimedb.nix b/nixos/tests/spacetimedb.nix
new file mode 100644
index 000000000000..91ee01c7b412
--- /dev/null
+++ b/nixos/tests/spacetimedb.nix
@@ -0,0 +1,64 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  let
+    allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "spacetimedb" ];
+    port1 = 3000;
+    port2 = 3005;
+  in
+  {
+    name = "spacetimedb";
+    meta.maintainers = [ lib.maintainers.akotro ];
+
+    nodes = {
+      machine1 =
+        { ... }:
+        {
+          nixpkgs.config.allowUnfreePredicate = allowUnfreePredicate;
+
+          services.spacetimedb = {
+            enable = true;
+            nginx = {
+              enable = true;
+              domain = "localhost";
+            };
+          };
+        };
+
+      machine2 =
+        { ... }:
+        {
+          nixpkgs.config.allowUnfreePredicate = allowUnfreePredicate;
+
+          services.spacetimedb = {
+            enable = true;
+            server.port = port2;
+            nginx = {
+              enable = true;
+              domain = "localhost";
+            };
+          };
+        };
+    };
+
+    testScript = ''
+      start_all()
+
+      machine1.wait_for_unit("spacetimedb.service")
+      machine1.wait_for_unit("nginx.service")
+      machine1.wait_for_open_port(${toString port1})
+
+      machine2.wait_for_unit("spacetimedb.service")
+      machine2.wait_for_unit("nginx.service")
+      machine2.wait_for_open_port(${toString port2})
+
+      with subtest("Ping spacetimedb on machine1 (default port: ${toString port1})"):
+        machine1.succeed("curl --fail --show-error --silent http://localhost:${toString port1}/v1/ping")
+        machine1.succeed("spacetime server ping local | grep 'Server is online'")
+
+      with subtest("Ping spacetimedb on machine2 (non-default port: ${toString port2})"):
+        machine2.succeed("spacetime server edit local --url http://localhost:${toString port2} --yes")
+        machine2.succeed("curl --fail --show-error --silent http://localhost:${toString port2}/v1/ping")
+        machine2.succeed("spacetime server ping local | grep 'Server is online'")
+    '';
+  }
+)
diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 523bfc391df3..13d60dfaf5b8 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -10,6 +10,7 @@
   librusty_v8 ? callPackage ./librusty_v8.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
   },
+  nixosTests,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
@@ -49,6 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mv $out/bin/spacetimedb-cli $out/bin/spacetime
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) spacetimedb;
+  };
+
   meta = {
     description = "Full-featured relational database system that lets you run your application logic inside the database";
     homepage = "https://github.com/clockworklabs/SpacetimeDB";
