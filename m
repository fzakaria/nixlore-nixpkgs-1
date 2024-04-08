From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/samba: use `mkEnableOption` when possible
Date: Mon, 08 Apr 2024 21:48:17 +0000
Message-ID: <302681.patch.06a0179fb047@nixpkgs.nixlore.dev>
In-Reply-To: <302681@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681/commits/06a0179fb047cb73a79a40130475817225d58bf4
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/samba.nix    | 55 +++++--------------
 1 file changed, 15 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index e27bed049f7b..d2ac151c27a4 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -75,38 +75,22 @@ in
     # !!! clean up the descriptions.
 
     services.samba = {
+      enable = lib.mkEnableOption "Samba, the SMB/CIFS protocol";
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable Samba, which provides file and print
-          services to Windows clients through the SMB/CIFS protocol.
-
-          ::: {.note}
-          If you use the firewall consider adding the following:
-
-              services.samba.openFirewall = true;
-          :::
-        '';
+      package = lib.mkPackageOption pkgs "samba" {
+        example = "samba4Full";
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to automatically open the necessary ports in the firewall.
-        '';
-      };
+      openFirewall = lib.mkEnableOption "opening the default ports in the firewall for Samba";
 
-      smbd.enable = mkOption {
-        type = types.bool;
+      smbd.enable = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = lib.mdDoc "Whether to enable Samba's smbd daemon.";
       };
 
-      nmbd.enable = mkOption {
-        type = types.bool;
+      nmbd.enable = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to enable Samba's nmbd, which replies to NetBIOS over IP name
@@ -115,8 +99,8 @@ in
         '';
       };
 
-      winbindd.enable = mkOption {
-        type = types.bool;
+      winbindd.enable = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to enable Samba's winbindd, which provides a number of services
@@ -125,19 +109,12 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "samba" {
-        example = "samba4Full";
-      };
+      nsswins = lib.mkEnableOption ''
+        WINS NSS (Name Service Switch) plug-in.
 
-      nsswins = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Whether to enable the WINS NSS (Name Service Switch) plug-in.
-          Enabling it allows applications to resolve WINS/NetBIOS names (a.k.a.
-          Windows machine names) by transparently querying the winbindd daemon.
-        '';
-      };
+        Enabling it allows applications to resolve WINS/NetBIOS names (a.k.a.
+        Windows machine names) by transparently querying the winbindd daemon
+      '';
 
       settings = lib.mkOption {
         type = lib.types.submodule { freeformType = settingsFormat.type; };
@@ -165,10 +142,8 @@ in
         '';
       };
     };
-
   };
 
-
   ###### implementation
 
   config = mkMerge
