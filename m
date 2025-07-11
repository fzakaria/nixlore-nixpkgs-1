From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/rustical: init module
Date: Fri, 11 Jul 2025 00:00:43 +0000
Message-ID: <424188.patch.76dd907da13b@nixpkgs.nixlore.dev>
In-Reply-To: <424188@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188/commits/76dd907da13bf692c4de66deebb0aaa947157dc4
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/rustical.nix  | 170 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/rustical.nix                      |  20 +++
 5 files changed, 194 insertions(+)
 create mode 100644 nixos/modules/services/networking/rustical.nix
 create mode 100644 nixos/tests/rustical.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 9e5212541d47..49420465d8d9 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -60,6 +60,8 @@
 
 - [nix-store-veritysetup](https://github.com/nikstur/nix-store-veritysetup-generator), a systemd generator to unlock the Nix Store as a dm-verity protected block device. Available as [boot.initrd.nix-store-veritysetup](options.html#opt-boot.initrd.nix-store-veritysetup.enable).
 
+- [Rustical](https://github.com/lennart-k/rustical), a calendar server aiming to be simple, fast and passwordless. Available as [services.rustical](options.html#opt-services.rustical.enable).
+
 - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
 
 - [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ccddf7c3e8fb..07e33380878c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1309,6 +1309,7 @@
   ./services/networking/routedns.nix
   ./services/networking/routinator.nix
   ./services/networking/rpcbind.nix
+  ./services/networking/rustical.nix
   ./services/networking/rxe.nix
   ./services/networking/sabnzbd.nix
   ./services/networking/scion/scion-control.nix
diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
new file mode 100644
index 000000000000..9baf19753eab
--- /dev/null
+++ b/nixos/modules/services/networking/rustical.nix
@@ -0,0 +1,170 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    getExe
+    maintainers
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+
+  inherit (lib.types)
+    attrsOf
+    bool
+    either
+    int
+    nullOr
+    path
+    port
+    str
+    submodule
+    ;
+
+  cfg = config.services.rustical;
+  settingsFormat = pkgs.formats.toml { };
+in
+{
+  options.services.rustical = {
+    enable = mkEnableOption "Rustical CalDAV and CardDAV server";
+    package = mkPackageOption pkgs "rustical" { };
+    settings = mkOption {
+      type = submodule {
+        freeformType = settingsFormat.type;
+        options.http.port = mkOption {
+          type = port;
+          default = 4000;
+          description = ''
+            Which port this service should listen on.
+          '';
+        };
+      };
+      default = { };
+      description = ''
+        Configuration for Rustical, written as TOML
+
+        Refer to the [documentation](https://lennart-k.github.io/rustical/installation/configuration) for options.
+      '';
+    };
+    environmentFile = mkOption {
+      type = nullOr path;
+      default = null;
+      example = "/run/secrets/rustical";
+      description = ''
+        An environment file as defined in {manpage}`systemd.exec(5)`.
+
+        Use this to inject secrets, e.g. database or auth credentials out of band.
+
+        Refer to the [documentation](https://lennart-k.github.io/rustical/installation/configuration/#environment-variables) for options.
+      '';
+    };
+    environment = mkOption {
+      type = attrsOf (either int str);
+      default = { };
+      description = ''
+        Environment variables passed to the service. Any config option name prefixed with RUSTICAL_ takes priority over the one in the configuration file.
+      '';
+      example = {
+        RUSTICAL_HTTP__PORT = 4000;
+      };
+    };
+    dataDir = mkOption {
+      type = path;
+      default = "/var/lib/rustical";
+      description = "The state directory for Rustical";
+    };
+    openFirewall = lib.mkOption {
+      type = bool;
+      default = false;
+      description = "Open ports in the firewall for the Rustical.";
+    };
+    user = mkOption {
+      type = str;
+      default = "rustical";
+      description = "User under which the rustical service runs.";
+    };
+    group = mkOption {
+      type = str;
+      default = "rustical";
+      description = "Group under which the rustical service runs.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.rustical.settings = {
+      # We assume dataDir is used, so we require this value,
+      # therefore no mkDefault
+      data_store.sqlite.db_url = "${cfg.dataDir}/db.sqlite3";
+      http.host = mkDefault "0.0.0.0";
+      frontend = {
+        enabled = mkDefault true;
+        allow_password_login = mkDefault true;
+      };
+      tracing.opentelemetry = mkDefault false;
+      dav_push.enabled = mkDefault true;
+      nextcloud_login.enabled = mkDefault true;
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.http.port ];
+    };
+
+    users = {
+      users.${cfg.user} = {
+        isSystemUser = true;
+        group = cfg.group;
+      };
+      groups.${cfg.group} = { };
+    };
+
+    systemd = {
+      services.rustical = {
+        description = "A CalDAV/CardDAV server";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = cfg.environment;
+        serviceConfig = {
+          Type = "simple";
+          ExecStart = "${getExe cfg.package} --config-file ${settingsFormat.generate "config.toml" cfg.settings}";
+          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+          StateDirectory = mkIf (cfg.dataDir == "/var/lib/rustical") "rustical";
+          User = cfg.user;
+          Group = cfg.group;
+          Restart = "on-failure";
+          # Hardening
+          SystemCallFilter = "@system-service";
+          SystemCallErrorNumber = "EPERM";
+          ProtectSystem = "strict";
+          ProtectHome = "yes";
+          ProtectKernelTunables = "yes";
+          ProtectKernelModules = "yes";
+          ProtectControlGroups = "yes";
+          ProtectProc = "invisible";
+          ProcSubset = "pid";
+          CapabilityBoundingSet = "";
+          AmbientCapabilities = "";
+          PrivateDevices = "yes";
+          PrivateTmp = "yes";
+          NoNewPrivileges = "yes";
+          ReadWritePaths = cfg.dataDir;
+          ProtectHostname = "yes";
+          ProtectClock = "yes";
+        };
+      };
+      tmpfiles.settings.rustical."${cfg.dataDir}".d = mkIf (cfg.dataDir != "/var/lib/rustical") {
+        inherit (cfg) user group;
+
+        mode = "0755";
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ PopeRigby ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 82d53c0613c6..68634c72071c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1291,6 +1291,7 @@ in
   rtkit = runTest ./rtkit.nix;
   rtorrent = runTest ./rtorrent.nix;
   rush = runTest ./rush.nix;
+  rustical = runTest ./rustical.nix;
   rustls-libssl = runTest ./rustls-libssl.nix;
   rxe = runTest ./rxe.nix;
   sabnzbd = runTest ./sabnzbd.nix;
diff --git a/nixos/tests/rustical.nix b/nixos/tests/rustical.nix
new file mode 100644
index 000000000000..00cd481bbb2e
--- /dev/null
+++ b/nixos/tests/rustical.nix
@@ -0,0 +1,20 @@
+{ ... }:
+{
+  name = "rustical";
+
+  nodes.machine =
+    { ... }:
+    {
+      services.rustical = {
+        enable = true;
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("rustical.service")
+    machine.wait_for_open_port(4000)
+    machine.succeed("curl --fail http://localhost:4000")
+  '';
+}
