From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] eris-go: add portable service module
Date: Wed, 26 Mar 2025 09:32:36 +0000
Message-ID: <393345.patch.efe0cd497b2f@nixpkgs.nixlore.dev>
In-Reply-To: <393345@nixpkgs.nixlore.dev>
References: <393345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393345/commits/efe0cd497b2f35e36cd2f679f722754776ab5da3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |   1 +
 nixos/tests/eris-server-modular.nix |  34 +++++++++
 pkgs/by-name/er/eris-go/package.nix |   8 ++-
 pkgs/by-name/er/eris-go/service.nix | 105 ++++++++++++++++++++++++++++
 4 files changed, 147 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/eris-server-modular.nix
 create mode 100644 pkgs/by-name/er/eris-go/service.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fa2b8c88cfa3..ed6093ecf744 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -320,6 +320,7 @@ in {
   ergo = handleTest ./ergo.nix {};
   ergochat = handleTest ./ergochat.nix {};
   eris-server = handleTest ./eris-server.nix {};
+  eris-server-modular = runTest ./eris-server-modular.nix;
   esphome = handleTest ./esphome.nix {};
   etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
   activation = pkgs.callPackage ../modules/system/activation/test.nix { };
diff --git a/nixos/tests/eris-server-modular.nix b/nixos/tests/eris-server-modular.nix
new file mode 100644
index 000000000000..13578af9770f
--- /dev/null
+++ b/nixos/tests/eris-server-modular.nix
@@ -0,0 +1,34 @@
+{ lib, ... }:
+{
+  _class = "nixosTest";
+  name = "eris-server";
+  meta.maintainers = with lib.maintainers; [ ehmry ];
+
+  nodes.server =
+    { config, pkgs, ... }:
+    {
+      environment.systemPackages = [
+        pkgs.eris-go
+        pkgs.eriscmd
+      ];
+      system.services.eris = {
+        imports = [ pkgs.eris-go.services.default ];
+        eris-server = {
+          enable = true;
+          decode = true;
+          listenHttp = "[::1]:80";
+          backends = [ "badger+file:///var/cache/eris.badger?get&put" ];
+        };
+      };
+    };
+
+  testScript =
+    { ... }:
+    ''
+      start_all()
+      server.wait_for_unit("eris.service")
+      server.wait_for_open_port(5683)
+      server.wait_for_open_port(80)
+      server.succeed("eriscmd get http://[::1] $(echo 'Hail ERIS!' | eriscmd put coap+tcp://[::1]:5683)")
+    '';
+}
diff --git a/pkgs/by-name/er/eris-go/package.nix b/pkgs/by-name/er/eris-go/package.nix
index 10c1444b79ae..c2e11a01bfb3 100644
--- a/pkgs/by-name/er/eris-go/package.nix
+++ b/pkgs/by-name/er/eris-go/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitea,
   nixosTests,
   installShellFiles,
+  eris-go,
 }:
 
 buildGoModule rec {
@@ -35,7 +36,12 @@ buildGoModule rec {
 
   env.skipNetworkTests = true;
 
-  passthru.tests = { inherit (nixosTests) eris-server; };
+  passthru.tests = { inherit (nixosTests) eris-server-modular; };
+
+  passthru.services.default = {
+    imports = [ ./service.nix ];
+    eris-server.package = eris-go; # FIXME: finalAttrs.finalPackage #321791
+  };
 
   meta = src.meta // {
     description = "Implementation of ERIS for Go";
diff --git a/pkgs/by-name/er/eris-go/service.nix b/pkgs/by-name/er/eris-go/service.nix
new file mode 100644
index 000000000000..d67022effaf8
--- /dev/null
+++ b/pkgs/by-name/er/eris-go/service.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.eris-server;
+  nullOrStr = with lib.types; nullOr str;
+in
+{
+  _class = "service";
+  options.eris-server = {
+
+    enable = lib.mkEnableOption "an ERIS server";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.eris-go;
+      defaultText = lib.literalExpression "pkgs.eris-go";
+      description = "Package to use for the ERIS server.";
+    };
+
+    decode = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether the HTTP service (when enabled) will decode ERIS content at /uri-res/N2R?urn:eris:.
+        Enabling this is recommended only for private or local-only servers.
+      '';
+    };
+
+    listenCoap = lib.mkOption {
+      type = nullOrStr;
+      default = ":5683";
+      example = "[::1]:5683";
+      description = ''
+        Server CoAP listen address. Listen on all IP addresses at port 5683 by default.
+        Please note that the server can service client requests for ERIS-blocks by
+        querying other clients connected to the server. Whether or not blocks are
+        relayed back to the server depends on client configuration but be aware this
+        may leak sensitive metadata and trigger network activity.
+      '';
+    };
+
+    listenHttp = lib.mkOption {
+      type = nullOrStr;
+      default = null;
+      example = "[::1]:8080";
+      description = "Server HTTP listen address. Do not listen by default.";
+    };
+
+    backends = lib.mkOption {
+      type = with lib.types; listOf str;
+      description = ''
+        List of backend URLs.
+        Add "get" and "put" as query elements to enable those operations.
+      '';
+      example = [
+        "badger+file:///var/db/eris.badger?get&put"
+        "coap+tcp://eris.example.com:5683?get"
+      ];
+    };
+  };
+
+  config = {
+    assertions = [
+      {
+        assertion = lib.strings.versionAtLeast cfg.package.version "20231219";
+        message = "Version of `config.services.eris-server.package` is incompatible with this module";
+      }
+    ];
+
+    process = {
+      executable = lib.getExe cfg.package;
+      args =
+        [ "server" ]
+        ++
+
+          (lib.optionals (cfg.listenCoap != null) [
+            "--coap"
+            cfg.listenCoap
+          ])
+        ++ (lib.optionals (cfg.listenHttp != null) [
+          "--http"
+          cfg.listenHttp
+        ])
+        ++ (lib.optional cfg.decode "--decode");
+      environment = {
+        ERIS_STORE_URL = toString cfg.backends;
+      };
+    };
+
+    systemd.service = {
+      description = "ERIS block server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "always";
+        RestartSec = 20;
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+      };
+    };
+  };
+}
