From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/ultraleap: init
Date: Wed, 08 May 2024 15:23:31 +0000
Message-ID: <310138.patch.1e01152e416b@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138/commits/1e01152e416beae0db82c4e58301a0fc04e2d4b8
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/ultraleap.nix | 75 +++++++++++++++++++
 3 files changed, 78 insertions(+)
 create mode 100644 nixos/modules/services/hardware/ultraleap.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index fca105e284f4..f73c1f663f04 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -83,6 +83,8 @@
 
 - [duckdns](https://www.duckdns.org), free dynamic DNS. Available with [services.duckdns](options.html#opt-services.duckdns.enable)
 
+- [Ultraleap Hand Tracking](https://docs.ultraleap.com/), a userspace driver for Ultraleap Motion Controller hardware. Available as [services.ultraleap](#opt-services.ultraleap.enable) and integrates into Monado as [services.monado.enableUltraleap](#opt-services.monado.enableUltraleap)
+
 - [nostr-rs-relay](https://git.sr.ht/~gheartsfield/nostr-rs-relay/), This is a nostr relay, written in Rust. Available as [services.nostr-rs-relay](options.html#opt-services.nostr-rs-relay.enable).
 
 - [Actual Budget](https://actualbudget.org/), a local-first personal finance app. Available as [services.actual](#opt-services.actual.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 856f209a443d..b4694ee17e95 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -649,6 +649,7 @@
   ./services/hardware/tuxedo-rs.nix
   ./services/hardware/udev.nix
   ./services/hardware/udisks2.nix
+  ./services/hardware/ultraleap.nix
   ./services/hardware/undervolt.nix
   ./services/hardware/upower.nix
   ./services/hardware/usbmuxd.nix
diff --git a/nixos/modules/services/hardware/ultraleap.nix b/nixos/modules/services/hardware/ultraleap.nix
new file mode 100644
index 000000000000..ec41397cf7cc
--- /dev/null
+++ b/nixos/modules/services/hardware/ultraleap.nix
@@ -0,0 +1,75 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe'
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkPackageOption
+    ;
+
+  cfg = config.services.ultraleap;
+in
+{
+  options.services.ultraleap = {
+    enable = mkEnableOption "Ultraleap hand tracking service";
+
+    servicePackage = mkPackageOption pkgs "ultraleap-hand-tracking-service" { };
+    layerPackage = mkPackageOption pkgs "openxr-ultraleap-layer" { };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ cfg.servicePackage ];
+
+    systemd.tmpfiles.settings."10-ultraleap"."/etc/ultraleap".d = {
+      user = "leap";
+      group = "leap";
+      mode = "0755";
+    };
+
+    systemd.services."ultraleap-hand-tracking-service" = {
+      description = "Ultraleap Tracking Service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        "LIBTRACK_IS_SERVICE" = mkDefault "1";
+      };
+
+      serviceConfig = {
+        Type = "exec";
+        ExecStart = getExe' cfg.servicePackage "leapd";
+        User = "leap";
+        Group = "leap";
+        KillMode = "process";
+        KillSignal = "SIGINT";
+        Restart = "on-failure";
+        LogsDirectory = "leap";
+      };
+    };
+
+    environment.systemPackages = [
+      cfg.servicePackage
+      cfg.layerPackage
+    ];
+    environment.pathsToLink = [ "/share/openxr" ];
+
+    users.users.leap = {
+      isSystemUser = true;
+      group = "leap";
+      # udev rules from -service grant access to plugdev
+      extraGroups = [ "plugdev" ];
+    };
+    users.groups.leap = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    Scrumplex
+    pandapip1
+  ];
+}
