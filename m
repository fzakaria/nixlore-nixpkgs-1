From: "octodi" <octodi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/nist-feed: init module
Date: Mon, 29 Jan 2024 17:54:26 +0000
Message-ID: <284812.patch.e7a63eede37f@nixpkgs.nixlore.dev>
In-Reply-To: <284812@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812/commits/e7a63eede37fa81dc2360c7ef633939e53c999a7
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nixos/modules/programs/nist-feed.nix
---
 .../manual/release-notes/rl-2405.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/nist-feed.nix          | 54 +++++++++++++++++++
 3 files changed, 57 insertions(+)
 create mode 100644 nixos/modules/programs/nist-feed.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 9dfeb6c8fe76..758d74f65071 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -65,6 +65,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [TuxClocker](https://github.com/Lurkki14/tuxclocker), a hardware control and monitoring program. Available as [programs.tuxclocker](#opt-programs.tuxclocker.enable).
 
+- [NIST-Feed](https://github.com/d3vil0p3r/nist-feed), notifies you about the newest published CVEs from NIST. Available as [programs.nist-feed](#opt-programs.nist-feed.enable).
+
 - [RustDesk](https://rustdesk.com), a full-featured open source remote control alternative for self-hosting and security with minimal configuration. Alternative to TeamViewer.
 
 - [systemd-lock-handler](https://git.sr.ht/~whynothugo/systemd-lock-handler/), a bridge between logind D-Bus events and systemd targets. Available as [services.systemd-lock-handler.enable](#opt-services.systemd-lock-handler.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 71498e397cb6..594ef8842621 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -222,6 +222,7 @@
   ./programs/neovim.nix
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
+  ./programs/nist-feed.nix
   ./programs/nix-index.nix
   ./programs/nix-ld.nix
   ./programs/nm-applet.nix
diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
new file mode 100644
index 000000000000..3b2265bd3eb6
--- /dev/null
+++ b/nixos/modules/programs/nist-feed.nix
@@ -0,0 +1,54 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.nist-feed;
+in
+{
+  options = {
+    programs.nist-feed = {
+      enable = mkEnableOption (mdDoc "NIST Feed, which notifies you about the newest published CVEs");
+      package = mkPackageOption pkgs "nist-feed" { };
+      extraArgs = mkOption {
+        type = types.str;
+        default = "-l -s CRITICAL";
+        description = mdDoc ''
+          Arguments to provide to NIST-Feed, see a full list at https://github.com/D3vil0p3r/NIST-Feed/blob/main/README.md#nist-feed
+        '';
+      };
+
+      onCalendar = mkOption {
+        type = types.str;
+        default = "*:0/30";
+        description = mdDoc ''
+          How often NIST-Feed executes.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    systemd.user.services.nist-feed = {
+        wantedBy = [ "default.target" ];
+        description = "A notification daemon for CVEs";
+        path = [ pkgs.curl pkgs.busybox ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${cfg.package}/bin/nist-feed ${cfg.extraArgs}";
+        };
+    };
+
+    systemd.user.timers.nist-feed = {
+        wantedBy = [ "default.target" ];
+        timerConfig = {
+          Unit = "nist-feed.service";
+          OnCalendar = cfg.onCalendar;
+          Persistent = "true";
+        };
+    };
+  };
+
+  meta.maintainers = with maintainers; [octodi];
+}
