From: "Radoslaw Sniezek" <radoslaw.sniezek@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/usbguard - add usbguard-notifier option and service
Date: Tue, 30 Jan 2024 10:29:08 +0000
Message-ID: <284979.patch.b7fa40d5a642@nixpkgs.nixlore.dev>
In-Reply-To: <284979@nixpkgs.nixlore.dev>
References: <284979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284979/commits/b7fa40d5a642a1c2271a884faa6e1bee024e30a6
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a option to usbguard module to enable a systemd service with usbguard-notifier application.
The application displays pop-ups when new USB devices are detected allowing the users
for easy accept/reject actions without going to command line.
---
 nixos/modules/services/security/usbguard.nix | 25 +++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index f167fbb2eca8..1c4ec3a2e9d1 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -157,6 +157,14 @@ in
         '';
       };
 
+      notifierEnable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Enable also usbguard-notifier with usbguard daemon.
+        '';
+      };
+
       dbus.enable = mkEnableOption (lib.mdDoc "USBGuard dbus daemon");
     };
   };
@@ -166,7 +174,7 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = if cfg.notifierEnable then [ cfg.package pkgs.usbguard-notifier ] else [ cfg.package ];
 
     systemd.services = {
       usbguard = {
@@ -228,6 +236,21 @@ in
 
         aliases = [ "dbus-org.usbguard.service" ];
       };
+
+      usbguard-notifier = mkIf cfg.notifierEnable {
+        description = "USBGuard Notifier Service";
+
+        wantedBy = [ "multi-user.target" ];
+        requires = [ "usbguard.service" ];
+
+        serviceConfig = {
+          Type = "simple";
+          BusName = "org.usbguard1";
+          ExecStart = "${pkgs.usbguard-notifier}/bin/usbguard-notifier";
+          Restart = "on-failure";
+        };
+
+      };
     };
 
     security.polkit.extraConfig =
