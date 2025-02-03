From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireshark: usbmon permissions
Date: Mon, 03 Feb 2025 20:29:03 +0000
Message-ID: <379179.patch.74eb8b6bf788@nixpkgs.nixlore.dev>
In-Reply-To: <379179@nixpkgs.nixlore.dev>
References: <379179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379179/commits/74eb8b6bf7883b2a50e4adf3a072519d89998a64
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an usbmon.enable option (default false) for setting permissions for
capturing USB traffic.
Add a dumpcap.enable option (default true) for setting permissions for
capturing network traffic.
fixes #375657
---
 nixos/modules/programs/wireshark.nix | 31 +++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/wireshark.nix b/nixos/modules/programs/wireshark.nix
index a804385b834c..922035700e27 100644
--- a/nixos/modules/programs/wireshark.nix
+++ b/nixos/modules/programs/wireshark.nix
@@ -16,13 +16,32 @@ in
         type = lib.types.bool;
         default = false;
         description = ''
-          Whether to add Wireshark to the global environment and configure a
-          setcap wrapper for 'dumpcap' for users in the 'wireshark' group.
+          Whether to add Wireshark to the global environment and create a 'wireshark'
+          group. To configure what users can capture, set the `dumpcap.enable` and
+          `usbmon.enable` options. By default, users in the 'wireshark' group are
+          allowed to capture network traffic but not USB traffic.
         '';
       };
       package = lib.mkPackageOption pkgs "wireshark-cli" {
         example = "wireshark";
       };
+      dumpcap.enable = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to allow users in the 'wireshark' group to capture network traffic. This
+          configures a setcap wrapper for 'dumpcap' for users in the 'wireshark' group.
+        '';
+      };
+      usbmon.enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to allow users in the 'wireshark' group to capture USB traffic. This adds
+          udev rules to give users in the 'wireshark' group read permissions to all devices
+          in the usbmon subsystem.
+        '';
+      };
     };
   };
 
@@ -30,12 +49,18 @@ in
     environment.systemPackages = [ wireshark ];
     users.groups.wireshark = { };
 
-    security.wrappers.dumpcap = {
+    security.wrappers.dumpcap = lib.mkIf cfg.dumpcap.enable {
       source = "${wireshark}/bin/dumpcap";
       capabilities = "cap_net_raw,cap_net_admin+eip";
       owner = "root";
       group = "wireshark";
       permissions = "u+rx,g+x";
     };
+
+    services.udev.packages = lib.mkIf cfg.usbmon.enable [
+      (pkgs.writeTextDir "etc/udev/rules.d/85-wireshark-usbmon.rules" ''
+        SUBSYSTEM=="usbmon", MODE="0640", GROUP="wireshark"
+      '')
+    ];
   };
 }
