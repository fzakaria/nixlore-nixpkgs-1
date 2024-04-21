From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wip: no root for wpa-supplicant
Date: Sun, 21 Apr 2024 11:51:54 +0000
Message-ID: <305722.patch.e8ed94517011@nixpkgs.nixlore.dev>
In-Reply-To: <305722@nixpkgs.nixlore.dev>
References: <305722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305722/commits/e8ed945170111051678b51669338b68c31f3d047
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wpa_supplicant.nix    | 13 +++++++-
 nixos/tests/wpa_supplicant.nix                | 10 +++----
 .../linux/wpa_supplicant/default.nix          |  1 +
 .../wpa_supplicant/unprivileged-dbus.patch    | 30 +++++++++++++++++++
 4 files changed, 48 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/os-specific/linux/wpa_supplicant/unprivileged-dbus.patch

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index c9dd1d1b0f01..342cc590ea19 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -107,6 +107,12 @@ let
       stopIfChanged = false;
 
       path = [ package ];
+      serviceConfig.User = "wpa-supplicant";
+      serviceConfig.Group = "wpa-supplicant";
+      serviceConfig.AmbientCapabilities = [
+        "cap_net_raw"
+        "cap_net_admin"
+      ];
       # if `userControl.enable`, the supplicant automatically changes the permissions
       #  and owning group of the runtime dir; setting `umask` ensures the generated
       #  config file isn't readable (except to root);  see nixpkgs#267693
@@ -456,7 +462,7 @@ in {
 
         group = mkOption {
           type = types.str;
-          default = "wheel";
+          default = "wpa-supplicant";
           example = "network";
           description = "Members of this group can control wpa_supplicant.";
         };
@@ -489,6 +495,11 @@ in {
   };
 
   config = mkIf cfg.enable {
+    users.groups.wpa-supplicant = {};
+    users.users.wpa-supplicant = {
+      isSystemUser = true;
+      group = "wpa-supplicant";
+    };
     assertions = flip mapAttrsToList cfg.networks (name: cfg: {
       assertion = with cfg; count (x: x != null) [ psk pskRaw auth ] <= 1;
       message = ''options networking.wireless."${name}".{psk,pskRaw,auth} are mutually exclusive'';
diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index 8c701ca7d5f7..350c942c2ac4 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -181,7 +181,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
 
       with subtest("Daemon is running and accepting connections"):
           basic.wait_for_unit("wpa_supplicant-wlan1.service")
-          status = basic.succeed("wpa_cli -i wlan1 status")
+          status = basic.succeed("sudo -u wpa-supplicant wpa_cli -i wlan1 status")
           assert "Failed to connect" not in status, \
                  "Failed to connect to the daemon"
 
@@ -189,22 +189,22 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
       machineSae.copy_from_vm("/run/hostapd/wlan0.hostapd.conf")
       with subtest("Daemon can connect to the SAE access point using SAE"):
           machineSae.wait_until_succeeds(
-            "wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
+            "sudo -u wpa-supplicant wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
           )
 
       with subtest("Daemon can connect to the SAE and WPA2 mixed access point using SAE"):
           machineMixedUsingSae.wait_until_succeeds(
-            "wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
+            "sudo -u wpa-supplicant wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
           )
 
       with subtest("Daemon can connect to the SAE and WPA2 mixed access point using WPA2"):
           machineMixedUsingWpa2.wait_until_succeeds(
-            "wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
+            "sudo -u wpa-supplicant wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
           )
 
       with subtest("Daemon can connect to the WPA2 access point using WPA2"):
           machineWpa2.wait_until_succeeds(
-            "wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
+            "sudo -u wpa-supplicant wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
           )
     '';
 })
diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 49355de17784..927370ac7769 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    ./unprivileged-dbus.patch
     # Fix a bug when using two config files
     ./Use-unique-IDs-for-networks-and-credentials.patch
   ] ++ lib.optionals readOnlyModeSSIDs [
diff --git a/pkgs/os-specific/linux/wpa_supplicant/unprivileged-dbus.patch b/pkgs/os-specific/linux/wpa_supplicant/unprivileged-dbus.patch
new file mode 100644
index 000000000000..7d007f216ee3
--- /dev/null
+++ b/pkgs/os-specific/linux/wpa_supplicant/unprivileged-dbus.patch
@@ -0,0 +1,30 @@
+commit e9a70008582562d9d83cf56ad5f93fe0c98e57b8
+Author: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
+Date:   Sun Apr 21 21:23:17 2024 +1000
+
+    unprivileged dbus
+
+diff --git a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
+index e81b495f4..eeea505cc 100644
+--- a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
++++ b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
+@@ -2,7 +2,7 @@
+  "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+  "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+ <busconfig>
+-        <policy user="root">
++        <policy user="wpa-supplicant">
+                 <allow own="fi.w1.wpa_supplicant1"/>
+ 
+                 <allow send_destination="fi.w1.wpa_supplicant1"/>
+diff --git a/wpa_supplicant/dbus/fi.w1.wpa_supplicant1.service.in b/wpa_supplicant/dbus/fi.w1.wpa_supplicant1.service.in
+index d97ff3921..ed6e421f2 100644
+--- a/wpa_supplicant/dbus/fi.w1.wpa_supplicant1.service.in
++++ b/wpa_supplicant/dbus/fi.w1.wpa_supplicant1.service.in
+@@ -1,5 +1,5 @@
+ [D-BUS Service]
+ Name=fi.w1.wpa_supplicant1
+ Exec=@BINDIR@/wpa_supplicant -u
+-User=root
++User=wpa-supplicant
+ SystemdService=wpa_supplicant.service
