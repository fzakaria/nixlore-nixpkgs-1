From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/netbird: introduce netbirds native relay
Date: Wed, 06 Nov 2024 14:56:20 +0000
Message-ID: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032/commits/e9b138453b96e209468b2c71bb1f72e1aa6cd385
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/netbird/management.nix         |   3 +
 .../services/networking/netbird/proxy.nix     |  21 +++
 .../services/networking/netbird/relay.nix     | 123 ++++++++++++++++++
 .../services/networking/netbird/server.md     |   3 +
 .../services/networking/netbird/server.nix    |  16 ++-
 nixos/tests/netbird.nix                       |   4 +-
 pkgs/by-name/ne/netbird/package.nix           |   2 +-
 7 files changed, 168 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/networking/netbird/relay.nix

diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
index e2528ab6b260..5b71c12ea77f 100644
--- a/nixos/modules/services/networking/netbird/management.nix
+++ b/nixos/modules/services/networking/netbird/management.nix
@@ -58,6 +58,9 @@ let
       Secret = "not-secure-secret";
       TimeBasedCredentials = false;
     };
+    Relay = {
+      CredentialsTTL = "24h";
+    };
 
     Signal = {
       Proto = "https";
diff --git a/nixos/modules/services/networking/netbird/proxy.nix b/nixos/modules/services/networking/netbird/proxy.nix
index 484c3908267d..75f2f68a01fb 100644
--- a/nixos/modules/services/networking/netbird/proxy.nix
+++ b/nixos/modules/services/networking/netbird/proxy.nix
@@ -20,6 +20,11 @@ in
       example = "1.2.3.4:1764";
     };
 
+    relayAddress = mkOption {
+      type = str;
+      description = "The external address to reach the relay service.";
+    };
+
     managementAddress = mkOption {
       type = str;
       description = "Address to reach the management api.";
@@ -85,6 +90,22 @@ in
           grpc_send_timeout 1d;
           grpc_socket_keepalive on;
         '';
+        locations."/relay".extraConfig = ''
+          proxy_pass http://${cfg.relayAddress}/relay;
+
+          # WebSocket support
+          proxy_http_version 1.1;
+          proxy_set_header Upgrade $http_upgrade;
+          proxy_set_header Connection "Upgrade";
+
+          # Timeout settings
+          proxy_read_timeout 3600s;
+          proxy_send_timeout 3600s;
+          proxy_connect_timeout 60s;
+
+          # Handle upstream errors
+          proxy_next_upstream error timeout invalid_header http_500 http_502 http_503 http_504;
+        '';
       };
     };
   };
diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
new file mode 100644
index 000000000000..104a472a9ec8
--- /dev/null
+++ b/nixos/modules/services/networking/netbird/relay.nix
@@ -0,0 +1,123 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    getExe'
+    mkEnableOption
+    mkIf
+    mkPackageOption
+    mkOption
+    mkDefault
+    ;
+
+  inherit (lib.types)
+    port
+    str
+    attrsOf
+    bool
+    either
+    submodule
+    path
+    ;
+
+  cfg = config.services.netbird.server.relay;
+in
+
+{
+  options.services.netbird.server.relay = {
+    enable = mkEnableOption "Netbird's Relay Service";
+
+    package = mkPackageOption pkgs "netbird-relay" { };
+
+    port = mkOption {
+      type = port;
+      default = 33080;
+      description = "Internal port of the relay server.";
+    };
+
+    settings = mkOption {
+      type = submodule {
+        freeformType = attrsOf (either str bool);
+        options.NB_EXPOSED_ADDRESS = mkOption {
+          type = str;
+          description = ''
+            The public address of this peer, to be distribute as part of relay operations.
+          '';
+        };
+      };
+
+      defaultText = ''
+        {
+          NB_LISTEN_ADDRESS = ":''${builtins.toString cfg.port}";
+          NB_METRICS_PORT = "9092";
+        }
+      '';
+
+      description = ''
+        An attribute set that will be set as the environment for the process.
+        Used for runtime configuration.
+        The exact values sadly aren't documented anywhere.
+        A starting point when searching for valid values is this [source file](https://github.com/netbirdio/netbird/blob/main/relay/cmd/root.go).
+      '';
+    };
+
+    authSecretFile = mkOption {
+      type = path;
+      description = ''
+        The path to a file containing the auth-secret used by netbird to connect to the relay server.
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    services.netbird.server.relay.settings = {
+      NB_LISTEN_ADDRESS = mkDefault ":${builtins.toString cfg.port}";
+      NB_METRICS_PORT = mkDefault "9092"; # Upstream default is 9090 but this would clash for nixos where all services run on the same host
+    };
+    systemd.services.netbird-relay = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.settings;
+
+      script = ''
+        export NB_AUTH_SECRET="$(<${cfg.authSecretFile})"
+        ${getExe' cfg.package "netbird-relay"}
+      '';
+      serviceConfig = {
+
+        Restart = "always";
+        RuntimeDirectory = "netbird-mgmt";
+        StateDirectory = "netbird-mgmt";
+        WorkingDirectory = "/var/lib/netbird-mgmt";
+
+        # hardening
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = true;
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+      };
+
+      stopIfChanged = false;
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/netbird/server.md b/nixos/modules/services/networking/netbird/server.md
index a5b9da5e82eb..a7a34a9fa9cf 100644
--- a/nixos/modules/services/networking/netbird/server.md
+++ b/nixos/modules/services/networking/netbird/server.md
@@ -15,8 +15,11 @@ There are quite a few settings that need to be passed to Netbird for it to funct
 # Netbird minmal Configuration
 
 ```nix
+{ pkgs, ... }:
 {
   services.netbird.server = {
+    enable = true;
+
     # Publicly exposed domain
     domain = "netbird.example.selfhosted";
 
diff --git a/nixos/modules/services/networking/netbird/server.nix b/nixos/modules/services/networking/netbird/server.nix
index b10a058010af..e4b17ac61499 100644
--- a/nixos/modules/services/networking/netbird/server.nix
+++ b/nixos/modules/services/networking/netbird/server.nix
@@ -27,11 +27,12 @@ in
     ./dashboard.nix
     ./management.nix
     ./signal.nix
+    ./relay.nix
     ./proxy.nix
   ];
 
   options.services.netbird.server = {
-    enable = mkEnableOption "Netbird Server stack, comprising the dashboard, management API and signal service";
+    enable = mkEnableOption "Netbird Server stack, comprising the dashboard, management API, relay and signal service";
 
     domain = mkOption {
       type = str;
@@ -53,9 +54,15 @@ in
           domain = mkDefault cfg.domain;
           enable = mkDefault cfg.enable;
         }
-        (mkIf cfg.signal.enable rec {
+        (mkIf cfg.signal.enable {
           settings.Signal.URI = mkDefault "${cfg.domain}:${builtins.toString cfg.signal.port}";
         })
+        (mkIf cfg.relay.enable {
+          settings.Relay = {
+            Addresses = [ cfg.relay.settings.NB_EXPOSED_ADDRESS ];
+            Secret._secret = cfg.relay.authSecretFile;
+          };
+        })
         (mkIf cfg.coturn.enable rec {
           turnDomain = cfg.domain;
           turnPort = config.services.coturn.listening-port;
@@ -81,6 +88,11 @@ in
         enable = mkDefault cfg.enable;
       };
 
+      relay = {
+        settings.NB_EXPOSED_ADDRESS = mkDefault "rel://${cfg.domain}:${builtins.toString cfg.relay.port}";
+        enable = mkDefault cfg.enable;
+      };
+
       coturn = {
         domain = mkDefault cfg.domain;
       };
diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
index 3ebc4c1174aa..501fbd0d8740 100644
--- a/nixos/tests/netbird.nix
+++ b/nixos/tests/netbird.nix
@@ -22,7 +22,7 @@ in
       services.kanidm = {
         # needed since default for nixos 24.11
         # is kanidm 1.4.6 which is insecure
-        package = pkgs.kanidm_1_5;
+        package = pkgs.kanidm_1_7;
         enableServer = true;
         serverSettings = {
           inherit tls_key tls_chain;
@@ -44,6 +44,7 @@ in
           domain = "nixos-test.internal";
           dashboard.settings.AUTH_AUTHORITY = "https://kanidm/oauth2/openid/netbird";
           management.oidcConfigEndpoint = "https://kanidm:8443/oauth2/openid/netbird/.well-known/openid-configuration";
+          relay.authSecretFile = (pkgs.writeText "secure-secret" "secret-value");
         };
       };
   };
@@ -127,6 +128,7 @@ in
     with subtest("server starting"):
       server.wait_for_unit("netbird-management.service")
       server.wait_for_unit("netbird-signal.service")
+      server.wait_for_unit("netbird-relay.service")
   ''
   # The status used to turn into `NeedsLogin`, but recently started crashing instead.
   # leaving the snippets in here, in case some update goes back to the old behavior and can be tested again
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index ee8e858fc7dd..1de10b203f59 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -168,6 +168,6 @@ buildGoModule (finalAttrs: {
       loc
       patrickdag
     ];
-     mainProgram = component.binaryName;
+    mainProgram = component.binaryName;
   };
 })
