From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/taguette: init
Date: Tue, 13 May 2025 12:41:37 +0000
Message-ID: <406742.patch.13a681af8bea@nixpkgs.nixlore.dev>
In-Reply-To: <406742@nixpkgs.nixlore.dev>
References: <406742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406742/commits/13a681af8bea299210e01f3c7e4fb5540cddab85
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/taguette.nix  | 160 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/taguette.nix                      |  34 ++++
 pkgs/by-name/ta/taguette/package.nix          |   7 +
 6 files changed, 205 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/taguette.nix
 create mode 100644 nixos/tests/taguette.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index ebbd62adee7c..d594e6668934 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -140,6 +140,8 @@
 
 - [victorialogs](https://docs.victoriametrics.com/victorialogs/), log database from VictoriaMetrics. Available as [services.victorialogs](#opt-services.victorialogs.enable)
 
+- [Taguette](https://www.taguette.org/), a free and open source web application for qualitative research. Available as [services.taguette](#opt-services.taguette.enable).
+
 - [gokapi](https://github.com/Forceu/Gokapi), Lightweight selfhosted Firefox Send alternative without public upload. AWS S3 supported. Available with [services.gokapi](options.html#opt-services.gokapi.enable)
 
 - [nostr-rs-relay](https://git.sr.ht/~gheartsfield/nostr-rs-relay/), This is a nostr relay, written in Rust. Available as [services.nostr-rs-relay](options.html#opt-services.nostr-rs-relay.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b0078c57335c..479e0257a02d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1649,6 +1649,7 @@
   ./services/web-apps/stirling-pdf.nix
   ./services/web-apps/strfry.nix
   ./services/web-apps/suwayomi-server.nix
+  ./services/web-apps/taguette.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/vikunja.nix
diff --git a/nixos/modules/services/web-apps/taguette.nix b/nixos/modules/services/web-apps/taguette.nix
new file mode 100644
index 000000000000..dfbcf3e3d430
--- /dev/null
+++ b/nixos/modules/services/web-apps/taguette.nix
@@ -0,0 +1,160 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+let
+  cfg = config.services.taguette;
+  opt = options.services.taguette;
+  settingsFormat = pkgs.formats.pythonVars { };
+in
+{
+  options = {
+    services.taguette = {
+      enable = lib.mkEnableOption "the Taguette server";
+      package = lib.mkPackageOption pkgs "taguette" { };
+
+      settings = lib.mkOption {
+        description = ''
+          Configuration options.
+        '';
+
+        defaultText = ''
+          NAME = "NixOS Taguette Server";
+        '';
+
+        default = {
+          NAME = lib.mkDefault "NixOS Taguette Server";
+          BIND_ADDRESS = lib.mkDefault cfg.host;
+          PORT = lib.mkDefault cfg.port;
+          BASE_PATH = lib.mkDefault "";
+          SECRET_KEY = lib.mkDefault (
+            if cfg.secretKeyFile != null then
+              ''
+                $(cat ${cfg.secretKeyFile})
+              ''
+            else
+              "{secret}"
+          );
+          DATABASE = lib.mkDefault cfg.databaseURL;
+          EMAIL = lib.mkDefault "NixOS Taguette Server <taguette@example.com>";
+          DEFAULT_LANGUAGE = lib.mkDefault "en_US";
+          COOKIES_PROMPT = lib.mkDefault false;
+          REGISTRATION_ENABLED = lib.mkDefault true;
+          SQLITE3_IMPORT_ENABLED = lib.mkDefault true;
+          X_HEADERS = lib.mkDefault false;
+          CONVERT_TO_HTML_TIMEOUT = lib.mkDefault 180;
+          CONVERT_FROM_HTML_TIMEOUT = lib.mkDefault 180;
+          TOS_FILE = lib.mkDefault null;
+          MAIL_SERVER = lib.mkDefault {
+            ssl = false;
+            host = "localhost";
+            port = 25;
+          };
+          EXTRA_FOOTER = lib.mkDefault null;
+          MULTIUSER = lib.mkDefault true;
+        };
+
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+        };
+      };
+
+      stateDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/taguette";
+        example = "/home/foo";
+        description = "State directory of Taguette.";
+      };
+
+      adminPasswordFile = lib.mkOption {
+        type = lib.types.path;
+        description = ''
+          Password for the admin account.
+          NOTE: Should be string not a store path, to prevent the file from being world readable
+        '';
+      };
+
+      secretKeyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Path to a file containing the secret key that will be used to sign cookies.
+          NOTE: Should be string not a store path, to prevent the file from being world readable
+        '';
+      };
+
+      host = lib.mkOption {
+        default = "127.0.0.1";
+        description = ''
+          The host name or IP address the server should listen to.
+        '';
+        type = lib.types.str;
+      };
+
+      port = lib.mkOption {
+        default = 7465;
+        description = ''
+          The port the server should listen to.
+        '';
+        type = lib.types.port;
+      };
+
+      databaseURL = lib.mkOption {
+        default = "sqlite:////var/lib/taguette/taguette.db";
+        description = ''
+          The database file to use.
+        '';
+        type = lib.types.str;
+      };
+
+      openFirewall = lib.mkEnableOption "firewall passthrough for Taguette";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # Override the `settings` with custom config options
+    services.taguette.settings = opt.settings.default;
+
+    systemd.services.taguette =
+      let
+        config = settingsFormat.generate "config" (cfg.settings);
+      in
+      {
+        description = "Taguette server";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+
+        serviceConfig = {
+          WorkingDirectory = cfg.stateDir;
+          StateDirectory = "taguette";
+          RuntimeDirectory = "taguette";
+          Environment = [
+            "HOME=%S/taguette"
+          ];
+          LoadCredential = [
+            "admin_password:${cfg.adminPasswordFile}"
+          ];
+          DynamicUser = true;
+          PrivateTmp = "yes";
+          Restart = "on-failure";
+        };
+
+        script = ''
+          PW_FILE="$CREDENTIALS_DIRECTORY/admin_password"
+          (
+            PW=$(cat "$PW_FILE")
+            echo "$PW"
+          ) | exec ${lib.getExe cfg.package} --no-browser server ${config}
+        '';
+      };
+
+    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 50fb8a3119be..a3b444ca86d5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1344,6 +1344,7 @@ in
   systemd-homed = handleTest ./systemd-homed.nix { };
   systemtap = handleTest ./systemtap.nix { };
   startx = import ./startx.nix { inherit pkgs runTest; };
+  taguette = runTest ./taguette.nix;
   taler = handleTest ./taler { };
   tandoor-recipes = handleTest ./tandoor-recipes.nix { };
   tandoor-recipes-script-name = handleTest ./tandoor-recipes-script-name.nix { };
diff --git a/nixos/tests/taguette.nix b/nixos/tests/taguette.nix
new file mode 100644
index 000000000000..db4fe09104f8
--- /dev/null
+++ b/nixos/tests/taguette.nix
@@ -0,0 +1,34 @@
+{ lib, ... }:
+let
+  mainPort = 8080;
+in
+{
+  name = "taguette";
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        services.taguette = {
+          enable = true;
+          port = mainPort;
+          adminPasswordFile = pkgs.writeText "admin_password.txt" ''
+            admin
+          '';
+        };
+      };
+  };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("taguette.service")
+    machine.wait_for_open_port(${builtins.toString mainPort})
+
+    machine.succeed("curl http://127.0.0.1:${builtins.toString mainPort}")
+  '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/by-name/ta/taguette/package.nix b/pkgs/by-name/ta/taguette/package.nix
index b2aa74de8882..19f67f0ab321 100644
--- a/pkgs/by-name/ta/taguette/package.nix
+++ b/pkgs/by-name/ta/taguette/package.nix
@@ -7,6 +7,7 @@
   runtimeInputs ? [
     calibre
   ],
+  nixosTests,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -78,6 +79,12 @@ python3Packages.buildPythonApplication rec {
     "taguette"
   ];
 
+  passthru = {
+    tests = {
+      inherit (nixosTests) taguette;
+    };
+  };
+
   meta = {
     description = "Free and open source qualitative research tool";
     homepage = "https://gitlab.com/remram44/taguette";
