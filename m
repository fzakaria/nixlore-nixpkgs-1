From: "akotro" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/it-tools: init module
Date: Fri, 07 Feb 2025 18:17:42 +0000
Message-ID: <380162.patch.f39794d3696d@nixpkgs.nixlore.dev>
In-Reply-To: <380162@nixpkgs.nixlore.dev>
References: <380162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380162/commits/f39794d3696d951c8e54560eff99167bffdd550c
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/web-apps/it-tools.nix | 122 +++++++++++++++++++
 nixos/tests/all-tests.nix                    |   1 +
 nixos/tests/it-tools/caddy.nix               |  23 ++++
 nixos/tests/it-tools/default.nix             |   5 +
 nixos/tests/it-tools/nginx.nix               |  23 ++++
 pkgs/by-name/it/it-tools/package.nix         |   6 +
 7 files changed, 181 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/it-tools.nix
 create mode 100644 nixos/tests/it-tools/caddy.nix
 create mode 100644 nixos/tests/it-tools/default.nix
 create mode 100644 nixos/tests/it-tools/nginx.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9507f4472eb9..1cfa57088e33 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1616,6 +1616,7 @@
   ./services/web-apps/invidious.nix
   ./services/web-apps/invoiceplane.nix
   ./services/web-apps/isso.nix
+  ./services/web-apps/it-tools.nix
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/kanboard.nix
diff --git a/nixos/modules/services/web-apps/it-tools.nix b/nixos/modules/services/web-apps/it-tools.nix
new file mode 100644
index 000000000000..00c8b9a16b0e
--- /dev/null
+++ b/nixos/modules/services/web-apps/it-tools.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.it-tools;
+in
+{
+  options.services.it-tools = {
+    enable = lib.mkEnableOption "it-tools";
+
+    package = lib.mkPackageOption pkgs "it-tools" { };
+
+    nginx = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to configure nginx.
+        '';
+      };
+
+      domain = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          The domain used by the nginx virtualHost.
+        '';
+      };
+
+      forceSSL = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether or not to force the use of SSL.";
+      };
+
+      useACMEHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          A host of an existing Let's Encrypt certificate to use.
+
+          *Note that this still requires services.it-tools.nginx.domain to be set.
+        '';
+      };
+    };
+
+    caddy = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to configure caddy.
+        '';
+      };
+
+      domain = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          The domain used by the caddy virtualHost.
+        '';
+      };
+
+      useACMEHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          A host of an existing Let's Encrypt certificate to use.
+
+          *Note that this still requires services.it-tools.caddy.domain to be set.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.nginx = lib.mkIf cfg.nginx.enable {
+      enable = true;
+      recommendedProxySettings = true;
+
+      virtualHosts.${cfg.nginx.domain} = {
+        forceSSL = cfg.nginx.forceSSL;
+
+        enableACME = lib.mkDefault (cfg.nginx.forceSSL && cfg.nginx.useACMEHost == null);
+        useACMEHost = cfg.nginx.useACMEHost;
+
+        root = "${cfg.package}/lib";
+      };
+    };
+
+    services.caddy = lib.mkIf cfg.caddy.enable {
+      enable = true;
+
+      virtualHosts.${cfg.caddy.domain} = {
+        useACMEHost = cfg.caddy.useACMEHost;
+
+        extraConfig = ''
+          root * ${cfg.package}/lib
+          file_server
+        '';
+      };
+    };
+
+    assertions = [
+      {
+        assertion = !cfg.nginx.enable || (cfg.nginx.domain != null);
+        message = "To use services.it-tools.nginx, you need to set services.it-tools.nginx.domain";
+      }
+      {
+        assertion = !cfg.caddy.enable || (cfg.caddy.domain != null);
+        message = "To use services.it-tools.caddy, you need to set services.it-tools.caddy.domain";
+      }
+    ];
+  };
+
+  meta.maintainers = [
+    lib.maintainers.akotro
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c0d43a9bea5a..59c045718ac0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -754,6 +754,7 @@ in
   iscsi-root = runTest ./iscsi-root.nix;
   isolate = runTest ./isolate.nix;
   isso = runTest ./isso.nix;
+  it-tools = import ./it-tools { inherit recurseIntoAttrs runTest; };
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
   jellyseerr = runTest ./jellyseerr.nix;
diff --git a/nixos/tests/it-tools/caddy.nix b/nixos/tests/it-tools/caddy.nix
new file mode 100644
index 000000000000..f50a18c5fd19
--- /dev/null
+++ b/nixos/tests/it-tools/caddy.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+{
+  name = "it-tools-caddy";
+  meta.maintainers = [ lib.maintainers.akotro ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.it-tools = {
+        enable = true;
+        caddy = {
+          enable = true;
+          domain = "localhost:80";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("caddy.service")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl --fail --show-error --silent http://localhost:80/ | grep '<title>IT Tools - Handy online tools for developers</title>'")
+  '';
+}
diff --git a/nixos/tests/it-tools/default.nix b/nixos/tests/it-tools/default.nix
new file mode 100644
index 000000000000..702fc687104c
--- /dev/null
+++ b/nixos/tests/it-tools/default.nix
@@ -0,0 +1,5 @@
+{ recurseIntoAttrs, runTest, ... }:
+recurseIntoAttrs {
+  nginx = runTest ./nginx.nix;
+  caddy = runTest ./caddy.nix;
+}
diff --git a/nixos/tests/it-tools/nginx.nix b/nixos/tests/it-tools/nginx.nix
new file mode 100644
index 000000000000..1616a09f59f5
--- /dev/null
+++ b/nixos/tests/it-tools/nginx.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+{
+  name = "it-tools-nginx";
+  meta.maintainers = [ lib.maintainers.akotro ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.it-tools = {
+        enable = true;
+        nginx = {
+          enable = true;
+          domain = "localhost";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl --fail --show-error --silent http://localhost:80/ | grep '<title>IT Tools - Handy online tools for developers</title>'")
+  '';
+}
diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
index de26c725090e..b652c2b746fe 100644
--- a/pkgs/by-name/it/it-tools/package.nix
+++ b/pkgs/by-name/it/it-tools/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nodejs,
   pnpm_8,
+  nixosTests,
 }:
 stdenv.mkDerivation rec {
   pname = "it-tools";
@@ -44,6 +45,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    it-tools-nginx = nixosTests.it-tools.nginx;
+    it-tools-caddy = nixosTests.it-tools.caddy;
+  };
+
   meta = {
     description = "Self-hostable website containing handy tools for developers, with great UX";
     homepage = "https://it-tools.tech/";
