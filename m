From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/xen: make the guest profile into a proper module
Date: Wed, 11 Sep 2024 01:02:12 +0000
Message-ID: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
In-Reply-To: <341129@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129/commits/12797f613455261f32d122b0d63c87b6d118e517
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns xen-domU.nix into an extension of the virtualisation.xen options,
allowing users to enable the xen-guest-agent service (all VM types), and
enable recommended settings for minimal PV/PVH domains.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/virtualisation/xen-domU.nix | 72 ++++++++++++++++++-----
 2 files changed, 57 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b7c5b0d507f9..46436ac9e1fe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1959,6 +1959,7 @@
   ./virtualisation/waydroid.nix
   ./virtualisation/xe-guest-utilities.nix
   ./virtualisation/xen-dom0.nix
+  ./virtualisation/xen-domU.nix
   # keep-sorted end
   {
     documentation.nixos.extraModules = [
diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
index 9c0045e8f8cc..faf71f3b195c 100644
--- a/nixos/modules/virtualisation/xen-domU.nix
+++ b/nixos/modules/virtualisation/xen-domU.nix
@@ -1,23 +1,63 @@
-# Common configuration for Xen DomU NixOS virtual machines.
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib) mkEnableOption mkIf mkPackageOption;
+  inherit (lib.teams.xen) members;
 
-{ ... }:
+  xen = config.virtualisation.xen;
+  cfg = xen.guest;
+in
 
 {
-  boot.loader.grub.device = "nodev";
+  options.virtualisation.xen.guest = {
+    enable = mkEnableOption "the Xen Guest Agent daemon, for easier XenStore access inside unprivileged domains";
+    package = mkPackageOption pkgs "Xen Guest Agent" { default = "xen-guest-agent"; };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !xen.enable;
+        message = "The Xen domU module cannot be enabled in a Xen dom0.";
+      }
+      {
+        assertion = !config.services.xe-guest-utilities.enable;
+        message = "The XenServer guest utilities cannot be enabled alongside the Xen Guest Agent.";
+      }
+    ];
 
-  boot.initrd.kernelModules = [
-    "xen-blkfront"
-    "xen-tpmfront"
-    "xen-kbdfront"
-    "xen-fbfront"
-    "xen-netfront"
-    "xen-pcifront"
-    "xen-scsifront"
-  ];
+    environment.systemPackages = [ cfg.package ];
 
-  # Send syslog messages to the Xen console.
-  services.syslogd.tty = "hvc0";
+    systemd = {
+      packages = [ cfg.package ];
+      services.xen-guest-agent.wantedBy = [ "multi-user.target" ];
+    };
 
-  # Don't run ntpd, since we should get the correct time from Dom0.
-  services.timesyncd.enable = false;
+    boot = {
+      kernelParams = [ "console=hvc0" ];
+      kernelModules = [
+        "9pnet_xen"
+        "xen_wdt"
+        "drm_xen_front"
+        "snd_xen_front"
+      ];
+      initrd.kernelModules = [
+        "xen_blkfront"
+        "xen_tpmfront"
+        "xen_kbdfront"
+        "xen_fbfront"
+        "xen_netfront"
+        "xen_pcifront"
+        "xen_scsifront"
+        "xen_hcd"
+        "xenfs"
+      ];
+    };
+  };
+  meta.maintainers = members;
 }
