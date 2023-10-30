From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/portmaster: init
Date: Mon, 30 Oct 2023 21:16:46 +0000
Message-ID: <264454.patch.6aafa6983ba5@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454/commits/6aafa6983ba5c677d3c8b542475a3f5cb41c908f
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/portmaster.nix        | 122 ++++++++++++++++++
 pkgs/by-name/po/portmaster-app/package.nix    |  46 +++++++
 3 files changed, 169 insertions(+)
 create mode 100644 nixos/modules/services/networking/portmaster.nix
 create mode 100644 pkgs/by-name/po/portmaster-app/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index efa81f833fb5..8031b84040b7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1231,6 +1231,7 @@
   ./services/networking/pixiecore.nix
   ./services/networking/pleroma.nix
   ./services/networking/polipo.nix
+  ./services/networking/portmaster.nix
   ./services/networking/powerdns.nix
   ./services/networking/pppd.nix
   ./services/networking/pptpd.nix
diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
new file mode 100644
index 000000000000..6d31cfb3c303
--- /dev/null
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -0,0 +1,122 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.portmaster;
+  inherit (lib)
+    mkOption
+    mkEnableOption
+    types
+    mkIf
+    optionalString
+    maintainers
+    ;
+in
+{
+  options.services.portmaster = {
+    enable = mkEnableOption "Portmaster Core Daemon";
+
+    devmode.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        This option enables the Portmaster Core devmode.
+
+        The devmode makes the Portmaster UI available at `127.0.0.1:817`.
+      '';
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "portmaster";
+      description = ''
+        The user to run Portmaster as.
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "portmaster";
+      description = ''
+        The group to run Portmaster under.
+      '';
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/portmaster";
+      description = ''
+        The directory where Portmaster stores its data files.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.${cfg.user} = {
+      group = cfg.group;
+      home = cfg.dataDir;
+      createHome = true;
+      isSystemUser = true;
+      description = "Portmaster daemon user";
+    };
+
+    users.groups.${cfg.group}.gid = config.users.users.${cfg.user}.uid;
+
+    systemd.services.portmaster = {
+      enable = true;
+      description = "Portmaster by Safing";
+      documentation = [ "https://docs.safing.io" ];
+
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = [ pkgs.iptables ];
+
+      preStart = "${pkgs.portmaster}/bin/portmaster-start" + " --data \"${cfg.dataDir}\"" + " update";
+
+      script =
+        lib.getExe' pkgs.portmaster "portmaster-core"
+        + " --data \"${cfg.dataDir}\""
+        + optionalString cfg.devmode.enable " -devmode";
+
+      postStop =
+        lib.getExe' pkgs.portmaster "portmaster-start" + " --data \"${cfg.dataDir}\"" + " recover-iptables";
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = "10";
+        LockPersonality = "yes";
+        MemoryDenyWriteExecute = "yes";
+        NoNewPrivileges = "yes";
+        User = cfg.user;
+        Group = cfg.group;
+        PrivateTmp = "yes";
+        PIDFile = "${cfg.dataDir}/core-lock.pid";
+        Environment = [ "LOGLEVEL=info" ];
+        ProtectSystem = "true";
+        ReadWritePaths = [ cfg.dataDir ];
+        RestrictAddressFamilies = "AF_UNIX AF_NETLINK AF_INET AF_INET6";
+        RestrictNamespaces = "yes";
+        ProtectHome = "read-only";
+        ProtectKernelTunables = "yes";
+        ProtectKernelLogs = "yes";
+        ProtectControlGroups = "yes";
+        PrivateDevices = "yes";
+        AmbientCapabilities = "cap_chown cap_kill cap_net_admin cap_net_bind_service cap_net_broadcast cap_net_raw cap_sys_module cap_sys_ptrace cap_dac_override cap_fowner cap_fsetid";
+        CapabilityBoundingSet = "cap_chown cap_kill cap_net_admin cap_net_bind_service cap_net_broadcast cap_net_raw cap_sys_module cap_sys_ptrace cap_dac_override cap_fowner cap_fsetid";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service @module";
+        SystemCallErrorNumber = "EPERM";
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [
+    nyanbinary
+    sntx
+  ];
+}
diff --git a/pkgs/by-name/po/portmaster-app/package.nix b/pkgs/by-name/po/portmaster-app/package.nix
new file mode 100644
index 000000000000..0e37e7025b73
--- /dev/null
+++ b/pkgs/by-name/po/portmaster-app/package.nix
@@ -0,0 +1,46 @@
+{
+  portmaster,
+
+  buildNpmPackage,
+
+  lib,
+  rustPlatform,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  fetchNpmDeps,
+  importNpmLock,
+  ...
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "portmaster-app";
+
+  inherit (portmaster) version src;
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Noi1ft7P36AQSyutxHZY0966ZwAuXoqu2oLviN/qM0w=";
+
+  cargoRoot = "desktop/tauri/src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  npmDeps = fetchNpmDeps {
+    pname = "${finalAttrs.pname}-npm-deps";
+    inherit (finalAttrs) version;
+    src = "${finalAttrs.src}/desktop/angular";
+    hash = "sha256-Mqg6+3YYxJk0VJneprCEfSJ6MKGzR6j+BupojODJDEg=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+  ];
+
+  meta = {
+    inherit (portmaster.meta) homepage license changelog;
+    description = portmaster.meta.description + " (desktop app)";
+    maintainers = with lib.maintainers; [
+      nyanbinary
+      griffi-gh
+    ];
+  };
+})
