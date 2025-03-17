From: "Marvin Preuss" <marvin@xsteadfastx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tlsrouter: init module
Date: Mon, 17 Mar 2025 09:42:16 +0000
Message-ID: <390619.patch.1275cec70089@nixpkgs.nixlore.dev>
In-Reply-To: <390619@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619/commits/1275cec70089ba43cff09e6b089689a3b3da3429
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   5 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/tlsrouter.nix | 108 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/tlsrouter.nix                     |  42 +++++++
 pkgs/by-name/tl/tlsrouter/package.nix         |  10 +-
 6 files changed, 163 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/networking/tlsrouter.nix
 create mode 100644 nixos/tests/tlsrouter.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8a6f1d1f29d8..40009c00ce91 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -30,6 +30,11 @@
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
 
+- [tlsrouter](https://github.com/inetaf/tcpproxy), a TLS proxy that routes
+  connections to backends based on the TLS SNI (Server Name Indication) of the
+  TLS handshake, is available through
+  [services.tlsrouter](#opt-services.tlsrouter.enable).
+
 - [dufs](https://github.com/sigoden/dufs), a file server with WebDAV support,
   is available through [services.dufs](#opt-services.dufs.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index acdf7c9a2f9a..f251a4870b3a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1490,6 +1490,7 @@
   ./services/networking/tinc.nix
   ./services/networking/tinydns.nix
   ./services/networking/tinyproxy.nix
+  ./services/networking/tlsrouter.nix
   ./services/networking/tmate-ssh-server.nix
   ./services/networking/tox-bootstrapd.nix
   ./services/networking/tox-node.nix
diff --git a/nixos/modules/services/networking/tlsrouter.nix b/nixos/modules/services/networking/tlsrouter.nix
new file mode 100644
index 000000000000..8868cca942b6
--- /dev/null
+++ b/nixos/modules/services/networking/tlsrouter.nix
@@ -0,0 +1,108 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    concatStringsSep
+    getExe
+    literalExpression
+    maintainers
+    mapAttrsToList
+    mkIf
+    mkOption
+    mkPackageOption
+    optionalString
+    types
+    ;
+
+  cfg = config.services.tlsrouter;
+
+  configFile = pkgs.writeText "tlsrouter.conf" (
+    concatStringsSep "\n" (
+      mapAttrsToList (src: opts: "${src} ${opts.backend}${optionalString opts.proxy " PROXY"}") cfg.routes
+    )
+  );
+in
+{
+  options.services.tlsrouter = {
+    enable = lib.mkEnableOption "TLS SNI router";
+
+    routes = mkOption {
+      type = types.attrsOf (
+        types.submodule {
+          options.proxy = mkOption {
+            type = types.bool;
+            default = false;
+            description = "If your backend supports HAProxy's PROXY protocol, you can enable it to receive the real client ip:port";
+          };
+          options.backend = mkOption {
+            type = types.nonEmptyStr;
+            description = "Backend address";
+            example = "localhost:1234";
+          };
+        }
+      );
+      description = "TLSRouter requires a configuration that tells it what backend to use for a given hostname";
+      example = literalExpression ''
+        {
+          # Basic hostname -> backend mapping
+          "go.universe.tf".backend = "localhost:1234";
+
+          # DNS wildcards are understood as well.
+          "*.go.universe.tf".backend = "1.2.3.4:8080";
+
+          # DNS wildcards can go anywhere in name.
+          "google.*".backend = "10.20.30.40:443";
+
+          # RE2 regexes are also available
+          "/(alpha|beta|gamma)\\.mon(itoring)?\\.dave\\.tf/".backend = "100.200.100.200:443";
+
+          # If your backend supports HAProxy's PROXY protocol, you can enable
+          # it to receive the real client ip:port.
+          "fancy.backend" = {
+            backend = "2.3.4.5:443";
+            proxy = true;
+          };
+        }
+      '';
+    };
+
+    listen = mkOption {
+      default = ":443";
+      type = types.str;
+      description = "Set the listen address.";
+    };
+
+    helloTimeout = mkOption {
+      default = "3s";
+      type = types.str;
+      description = "How long to wait for the start of the TLS handshake.";
+    };
+
+    package = mkPackageOption pkgs "tlsrouter" { };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.tlsrouter = {
+      description = "TLS SNI router";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        PermissionsStartOnly = true;
+        LimitNPROC = 512;
+        LimitNOFILE = 1048576;
+        CapabilityBoundingSet = "cap_net_bind_service";
+        AmbientCapabilities = "cap_net_bind_service";
+        NoNewPrivileges = true;
+        DynamicUser = true;
+        ExecStart = "${getExe cfg.package} -conf ${configFile} -listen ${cfg.listen} -hello-timeout ${cfg.helloTimeout}";
+        Restart = "on-failure";
+      };
+    };
+  };
+
+  meta.maintainers = [ maintainers.xsteadfastx ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 97a5e2c63d5c..c27210db626c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1952,6 +1952,7 @@ in
   tinyproxy = runTest ./tinyproxy.nix;
   tinywl = runTest ./tinywl.nix;
   tlshd = runTest ./tlshd.nix;
+  tlsrouter = runTest ./tlsrouter.nix;
   tlsrpt = runTest ./tlsrpt.nix;
   tmate-ssh-server = runTest ./tmate-ssh-server.nix;
   tomcat = runTest ./tomcat.nix;
diff --git a/nixos/tests/tlsrouter.nix b/nixos/tests/tlsrouter.nix
new file mode 100644
index 000000000000..aad50d3cded8
--- /dev/null
+++ b/nixos/tests/tlsrouter.nix
@@ -0,0 +1,42 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "tlsrouter";
+
+  meta.maintainers = with lib.maintainers; [ xsteadfastx ];
+
+  nodes.node = {
+    services = {
+      caddy = {
+        enable = true;
+        configFile = pkgs.writeText "Caddyfile" ''
+          {
+            https_port 3000
+          }
+
+          foo.bar.tld {
+            tls internal
+
+            respond "hello world"
+          }
+        '';
+      };
+
+      tlsrouter = {
+        enable = true;
+        routes."foo.bar.tld".backend = "127.0.0.1:3000";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    node.wait_for_unit("caddy")
+    node.wait_for_open_port(3000)
+
+    node.wait_for_unit("tlsrouter")
+    node.wait_for_open_port(443)
+
+    node.succeed("curl --fail -k --resolve foo.bar.tld:443:127.0.0.1 https://foo.bar.tld | grep hello")
+  '';
+}
diff --git a/pkgs/by-name/tl/tlsrouter/package.nix b/pkgs/by-name/tl/tlsrouter/package.nix
index f34982b2b571..72bde606d21b 100644
--- a/pkgs/by-name/tl/tlsrouter/package.nix
+++ b/pkgs/by-name/tl/tlsrouter/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "tlsrouter";
-  version = "0-unstable-2025-02-22";
+  version = "0-unstable-2026-09-22";
 
   src = fetchFromGitHub {
     owner = "inetaf";
     repo = "tcpproxy";
-    rev = "c4b9df066048ad2ab5c32235362fa94444a24ebe";
-    hash = "sha256-N/kdZ1esDnEaboDLU/WjXftA0a2PcOFnxDfojSYXyNQ=";
+    rev = "c159a60511096e475e3489ce13ae57e752c78f99";
+    hash = "sha256-414PJnfDIHEJJH0CAiegMrM0ehsLyW3g/4afzsjdJX8=";
   };
 
   vendorHash = "sha256-AFgBQsufrJhfMnbSAOyfgSK6StMix0zKvsRJJx4jmtY=";
@@ -22,8 +22,10 @@ buildGoModule {
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
+  __structuredAttrs = true;
+
   meta = {
-    description = "TLSRouter is a TLS proxy that routes connections to backends based on the TLS SNI (Server Name Indication) of the TLS handshake.";
+    description = "TLSRouter is a TLS proxy that routes connections to backends based on the TLS SNI (Server Name Indication) of the TLS handshake";
     homepage = "https://github.com/inetaf/tcpproxy";
     mainProgram = "tlsrouter";
     license = lib.licenses.asl20;
