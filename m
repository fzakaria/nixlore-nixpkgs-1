From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cmk-agent: init module
Date: Thu, 17 Apr 2025 13:18:04 +0000
Message-ID: <399463.patch.08879391448e@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463/commits/08879391448eda38a24d8ee13ead1a6810ae5ef8
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Chaostheorie <cobalt@cobalt.rocks>
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/monitoring/checkmk-agent.nix     | 57 +++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/checkmk-agent.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ca0762676bc6..04ee261e225a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -46,6 +46,8 @@
 
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
 
+- [Checkmk agent](https://checkmk.com), the Checkmk agent to monitor *nix style systems. Available as [services.checkmk-agent](#opt-services.checkmk-agent.enable).
+
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
 
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7a7d54a9c6dd..37a415e566a7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1033,6 +1033,7 @@
   ./services/monitoring/beszel-hub.nix
   ./services/monitoring/cadvisor.nix
   ./services/monitoring/certspotter.nix
+  ./services/monitoring/checkmk-agent.nix
   ./services/monitoring/cockpit.nix
   ./services/monitoring/collectd.nix
   ./services/monitoring/das_watchdog.nix
diff --git a/nixos/modules/services/monitoring/checkmk-agent.nix b/nixos/modules/services/monitoring/checkmk-agent.nix
new file mode 100644
index 000000000000..d31e6c79c3fd
--- /dev/null
+++ b/nixos/modules/services/monitoring/checkmk-agent.nix
@@ -0,0 +1,57 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.checkmk-agent;
+in
+{
+  options.services.checkmk-agent = {
+    enable = lib.mkEnableOption "checkmk agent";
+    package = lib.mkPackageOption pkgs "checkmk-agent" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.cmk-agent = {
+      packages = [ cfg.package ];
+      isSystemUser = true;
+      home = "/var/lib/check_mk_agent";
+      group = "cmk-agent";
+    };
+    users.groups.cmk-agent = { };
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.tmpfiles.settings."10-checkmk" =
+      let
+        cfg = {
+          group = "cmk-agent";
+          user = "cmk-agent";
+          mode = "700";
+        };
+      in
+      {
+        "/var/lib/check_mk_agent".d = cfg;
+        "/var/lib/check_mk_agent/spool".d = cfg;
+        "/etc/check_mk".d = cfg;
+      };
+
+    systemd = {
+      services = {
+        "check-mk-agent@".enable = true;
+        cmk-agent-ctl-daemon = {
+          enable = true;
+          wantedBy = [ "multi-user.target" ];
+        };
+      };
+      sockets.check-mk-agent = {
+        enable = true;
+        wantedBy = [ "multi-user.target" ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ weriomat ];
+}
