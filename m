From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/encrypted-dns-server: init
Date: Tue, 27 May 2025 20:52:13 +0000
Message-ID: <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
In-Reply-To: <411530@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530/commits/c5488e952915f573c2fd490a874031d7aeb100e0
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../networking/encrypted-dns-server.nix       | 132 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/encrypted-dns-server.nix          |  35 +++++
 .../en/encrypted-dns-server/package.nix       |   6 +
 6 files changed, 177 insertions(+)
 create mode 100644 nixos/modules/services/networking/encrypted-dns-server.nix
 create mode 100644 nixos/tests/encrypted-dns-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 21994daff24e..e008e6dd02d4 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [encrypted-dns-server](https://github.com/dnscrypt/encrypted-dns-server), a DoH and DNSCrypt server. Available as [services.encrypted-dns-server](#opt-services.encrypted-dns-server.enable).
+
 - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
 
 - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f864dbf613b2..64a91b5b03fd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1109,6 +1109,7 @@
   ./services/networking/doh-proxy-rust.nix
   ./services/networking/doh-server.nix
   ./services/networking/ejabberd.nix
+  ./services/networking/encrypted-dns-server.nix
   ./services/networking/envoy.nix
   ./services/networking/epmd.nix
   ./services/networking/ergo.nix
diff --git a/nixos/modules/services/networking/encrypted-dns-server.nix b/nixos/modules/services/networking/encrypted-dns-server.nix
new file mode 100644
index 000000000000..edd7b5b3e42d
--- /dev/null
+++ b/nixos/modules/services/networking/encrypted-dns-server.nix
@@ -0,0 +1,132 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.encrypted-dns-server;
+in
+{
+  options.services.encrypted-dns-server = {
+    enable = lib.mkEnableOption "encrypted-dns-server";
+    package = lib.mkPackageOption pkgs "encrypted-dns-server" { };
+
+    settings = lib.mkOption {
+      description = ''
+        Attrset that is converted and passed as TOML config file.
+        For available params, see: <https://github.com/DNSCrypt/encrypted-dns-server/blob/${pkgs.encrypted-dns-server.version}/example-encrypted-dns.toml>
+      '';
+      example = lib.literalExpression ''
+        {
+         upstream_addr = "127.0.0.1:53";
+         listen_addrs = [
+           {
+             local = "0.0.0.0:5443";
+             external = "0.0.0.0:5443";
+           }
+         ];
+        }
+      '';
+      type = lib.types.attrs;
+      default = { };
+    };
+
+    upstreamDefaults = lib.mkOption {
+      description = ''
+        Whether to base the config declared in {option}`services.encrypted-dns-server.settings` on the upstream example config (<https://github.com/DNSCrypt/encrypted-dns-server/blob/${pkgs.encrypted-dns-server.version}/example-encrypted-dns.toml>)
+
+        Disable this if you want to declare your dnscrypt config from scratch.
+      '';
+      type = lib.types.bool;
+      default = true;
+    };
+
+    configFile = lib.mkOption {
+      description = ''
+        Path to TOML config file. See: <https://github.com/DNSCrypt/encrypted-dns-server/blob/${pkgs.encrypted-dns-server.version}/example-encrypted-dns.toml>
+        If this option is set, it will override any configuration done in options.services.encrypted-dns-server.settings.
+      '';
+      example = "/etc/encrypted-dns-server/config.toml";
+      type = lib.types.path;
+      default =
+        pkgs.runCommand "encrypted-dns-server.toml"
+          {
+            json = builtins.toJSON cfg.settings;
+            passAsFile = [ "json" ];
+          }
+          ''
+            ${
+              if cfg.upstreamDefaults then
+                ''
+                  ${pkgs.buildPackages.remarshal}/bin/toml2json ${pkgs.encrypted-dns-server.src}/example-encrypted-dns.toml > example.json
+                  ${pkgs.buildPackages.jq}/bin/jq --slurp add example.json $jsonPath > config.json # merges the two
+                ''
+              else
+                ''
+                  cp $jsonPath config.json
+                ''
+            }
+            ${pkgs.buildPackages.remarshal}/bin/json2toml < config.json > $out
+          '';
+      defaultText = lib.literalMD "TOML file generated from {option}`services.encrypted-dns-server.settings`";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.encrypted-dns-server = {
+      description = "encrypted dns server";
+      wants = [
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+      before = [ "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        CacheDirectory = "encrypted-dns-server";
+        DynamicUser = true;
+        ExecStart = "${lib.getExe cfg.package} --config ${cfg.configFile}";
+        LockPersonality = true;
+        LogsDirectory = "encrypted-dns-server";
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        NonBlocking = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        Restart = "always";
+        RestartSec = 30;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RuntimeDirectory = "encrypted-dns-server";
+        StateDirectory = "encrypted-dns-server";
+        WorkingDirectory = "/var/lib/encrypted-dns-server";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "@chown"
+          "~@aio"
+          "~@keyring"
+          "~@memlock"
+          "~@setuid"
+          "~@timer"
+        ];
+      };
+    };
+  };
+  meta = {
+    buildDocsInSandbox = false;
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dd1a099ac1f2..315f8e032645 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -424,6 +424,7 @@ in
   ejabberd = runTest ./xmpp/ejabberd.nix;
   elk = handleTestOn [ "x86_64-linux" ] ./elk.nix { };
   emacs-daemon = runTest ./emacs-daemon.nix;
+  encrypted-dns-server = runTest ./encrypted-dns-server.nix;
   endlessh = runTest ./endlessh.nix;
   endlessh-go = runTest ./endlessh-go.nix;
   engelsystem = runTest ./engelsystem.nix;
diff --git a/nixos/tests/encrypted-dns-server.nix b/nixos/tests/encrypted-dns-server.nix
new file mode 100644
index 000000000000..bc193f40a701
--- /dev/null
+++ b/nixos/tests/encrypted-dns-server.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  let
+    dnscryptServicePort = 5443;
+  in
+  {
+    name = "encrypted-dns-server";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ paepcke ];
+    };
+
+    nodes = {
+      # encrypted dns server
+      server = {
+        services.encrypted-dns-server = {
+          enable = true;
+          settings = {
+            state_file = "/var/lib/encrypted-dns-server/encrypted-dns.state";
+            listen_addrs = [
+              {
+                local = "127.0.0.1:${toString dnscryptServicePort}";
+                external = "127.0.0.1:${toString dnscryptServicePort}";
+              }
+            ];
+          };
+        };
+      };
+    };
+
+    testScript = ''
+      server.wait_for_unit("encrypted-dns-server")
+      server.wait_for_open_port(dnscryptServicePort)
+    '';
+  }
+) { }
diff --git a/pkgs/by-name/en/encrypted-dns-server/package.nix b/pkgs/by-name/en/encrypted-dns-server/package.nix
index 57e42e80ce33..9ab87ca0dd16 100644
--- a/pkgs/by-name/en/encrypted-dns-server/package.nix
+++ b/pkgs/by-name/en/encrypted-dns-server/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libsodium,
   nix-update-script,
+  nixosTests,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
@@ -30,6 +31,11 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests = {
+    inherit (nixosTests) encrypted-dns-server;
+    service = nixosTests.encrypted-dns-server;
+  };
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/encrypted-dns";
