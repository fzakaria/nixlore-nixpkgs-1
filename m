From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/siyuan: init module
Date: Sun, 30 Jun 2024 15:54:40 +0000
Message-ID: <323617.patch.069f13578d83@nixpkgs.nixlore.dev>
In-Reply-To: <323617@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617/commits/069f13578d8326f3426dab5ae1a5db327a2d02a5
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/services/web-apps/siyuan.nix    | 96 +++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/siyuan.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 90668a5b0c11..a2e9e4e70b91 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -67,6 +67,8 @@
 
 - [Omnom](https://github.com/asciimoo/omnom), a webpage bookmarking and snapshotting service. Available as [services.omnom](options.html#opt-services.omnom.enable).
 
+- [Siyuan](https://b3log.org/siyuan/), a privacy-first personal knowledge management system that supports complete offline usage, as well as end-to-end encrypted data sync.
+
 - [Yggdrasil-Jumper](https://github.com/one-d-wide/yggdrasil-jumper) is an independent project that aims to transparently reduce latency of a connection over Yggdrasil network, utilizing NAT traversal to automatically bypass intermediary nodes.
 
 - [Zenoh](https://zenoh.io/), a pub/sub/query protocol with low overhead. The Zenoh router daemon is available as [services.zenohd](options.html#opt-services.zenohd.enable)
diff --git a/nixos/modules/services/web-apps/siyuan.nix b/nixos/modules/services/web-apps/siyuan.nix
new file mode 100644
index 000000000000..75c2b2b50abf
--- /dev/null
+++ b/nixos/modules/services/web-apps/siyuan.nix
@@ -0,0 +1,96 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optionalAttrs
+    types
+    ;
+
+  cfg = config.services.siyuan;
+  username = "siyuan";
+  workingDirectory = "/var/lib/siyuan";
+in
+
+{
+  options.services.siyuan = {
+    enable = mkEnableOption "the SiYuan service";
+
+    package = mkPackageOption pkgs "siyuan" { };
+
+    language = mkOption {
+      type = types.enum [
+        "zh_CN"
+        "zh_CHT"
+        "en_US"
+        "fr_FR"
+        "es_ES"
+      ];
+      default = "en_US";
+      description = "The language SiYuan should use.";
+    };
+
+    listenPort = mkOption {
+      type = types.port;
+      default = 6806;
+      description = "Port SiYuan should use.";
+    };
+
+    authCodeFile = mkOption {
+      type = types.path;
+      description = ''
+        File containing the authentication code to authorize access to SiYuan.
+      '';
+    };
+  };
+
+  config =
+    let
+      startScript = pkgs.writeShellScriptBin "siyuan-start" ''
+        ${cfg.package}/share/siyuan/resources/kernel/SiYuan-Kernel \
+          --accessAuthCode "$(cat ${cfg.authCodeFile})" \
+          --lang ${cfg.language} \
+          --port ${toString cfg.listenPort} \
+          --workspace ${workingDirectory} \
+          -wd ${cfg.package}/share/siyuan/resources
+      '';
+    in
+    mkIf cfg.enable {
+      systemd.services.siyuan =
+        {
+          description = "SiYuan Service";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "networking.target" ];
+          serviceConfig = {
+            ExecStart = lib.getExe startScript;
+            PrivateTmp = true;
+            Restart = "always";
+            User = username;
+            WorkingDirectory = workingDirectory;
+          };
+        }
+        // optionalAttrs config.boot.isContainer {
+          environment = {
+            "RUN_IN_CONTAINER" = true;
+          };
+        };
+
+      users.users.${username} = {
+        isSystemUser = true;
+        createHome = true;
+        description = "SiYuan service user";
+        home = workingDirectory;
+        group = username;
+      };
+
+      users.groups.${config.users.users.${username}.group} = { };
+    };
+}
