From: "sinanmohd" <sinan@sinanmohd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nocodb: init
Date: Sat, 01 Feb 2025 13:22:53 +0000
Message-ID: <378544.patch.0614426abdcf@nixpkgs.nixlore.dev>
In-Reply-To: <378544@nixpkgs.nixlore.dev>
References: <378544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378544/commits/0614426abdcfb6954c717f94a4bcff68e0342675
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/nocodb.nix        | 66 +++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 nixos/modules/services/misc/nocodb.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index d3df5e9d1ffe..572b367e94d4 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -65,6 +65,8 @@
 
 - [Homer](https://homer-demo.netlify.app/), a very simple static homepage for your server. Available as [services.homer](options.html#opt-services.homer).
 
+- [NocoDB](https://nocodb.com/), NocoDB allows building no-code database solutions with ease of spreadsheets. Available as [services.nocodb](options.html#opt-services.nocodb).
+
 - [Omnom](https://github.com/asciimoo/omnom), a webpage bookmarking and snapshotting service. Available as [services.omnom](options.html#opt-services.omnom.enable).
 
 - [Yggdrasil-Jumper](https://github.com/one-d-wide/yggdrasil-jumper) is an independent project that aims to transparently reduce latency of a connection over Yggdrasil network, utilizing NAT traversal to automatically bypass intermediary nodes.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 05418ae2764e..59d53d7b1f9f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -832,6 +832,7 @@
   ./services/misc/nix-optimise.nix
   ./services/misc/nix-ssh-serve.nix
   ./services/misc/novacomd.nix
+  ./services/misc/nocodb.nix
   ./services/misc/ntfy-sh.nix
   ./services/misc/nzbget.nix
   ./services/misc/nzbhydra2.nix
diff --git a/nixos/modules/services/misc/nocodb.nix b/nixos/modules/services/misc/nocodb.nix
new file mode 100644
index 000000000000..0494faaedcc1
--- /dev/null
+++ b/nixos/modules/services/misc/nocodb.nix
@@ -0,0 +1,66 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.nocodb;
+
+  defaultEnvs = {
+    DATABASE_URL = "sqlite:///%S/nocodb/sqlite.db";
+    PORT = builtins.toString cfg.port;
+  };
+in
+{
+  meta.maintainers = with lib.maintainers; [ sinanmohd ];
+
+  options.services.nocodb = {
+    enable = lib.mkEnableOption "nocodb";
+    package = lib.mkPackageOption pkgs "nocodb" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = "The port nocodb should be reachable from.";
+    };
+    environment = lib.mkOption {
+      default = { };
+      type = lib.types.attrsOf lib.types.str;
+      description = ''
+        Environment variables as defined in https://docs.nocodb.com/getting-started/self-hosted/environment-variables/.
+      '';
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      example = "/var/lib/nocodb/secrets";
+      default = null;
+      description = ''
+        Environment variables as defined in https://docs.nocodb.com/getting-started/self-hosted/environment-variables/.
+        Secrets may be passed to the service without adding them to the world-readable Nix store using this option.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.nocodb = {
+      description = "NocoDB allows building no-code database solutions with ease of spreadsheets";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      environment = defaultEnvs // cfg.environment;
+
+      serviceConfig = {
+        Type = "simple";
+        DynamicUser = true;
+        StateDirectory = "nocodb";
+        Restart = "on-failure";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = lib.getExe cfg.package;
+      };
+    };
+  };
+}
