From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: fix conditional activation of samba services
Date: Sat, 07 Sep 2024 08:17:41 +0000
Message-ID: <340272.patch.1938960bfea9@nixpkgs.nixlore.dev>
In-Reply-To: <340272@nixpkgs.nixlore.dev>
References: <340272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340272/commits/1938960bfea9923c36ee3960862259f6c6480884
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/samba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 71160659c90a..02688afb8aa5 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -183,7 +183,7 @@ in
         networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 137 138 ];
       })
 
-      (lib.mkIf cfg.nmbd.enable {
+      (lib.mkIf (cfg.enable && cfg.nmbd.enable) {
         systemd.services.samba-nmbd = {
           description = "Samba NMB Daemon";
           documentation = [ "man:nmbd(8)" "man:samba(7)" "man:smb.conf(5)" ];
@@ -214,7 +214,7 @@ in
         };
       })
 
-      (lib.mkIf cfg.smbd.enable {
+      (lib.mkIf (cfg.enable && cfg.smbd.enable) {
         systemd.services.samba-smbd = {
           description = "Samba SMB Daemon";
           documentation = [ "man:smbd(8)" "man:samba(7)" "man:smb.conf(5)" ];
@@ -250,7 +250,7 @@ in
         };
       })
 
-      (lib.mkIf cfg.winbindd.enable {
+      (lib.mkIf (cfg.enable && cfg.winbindd.enable) {
         systemd.services.samba-winbindd = {
           description = "Samba Winbind Daemon";
           documentation = [ "man:winbindd(8)" "man:samba(7)" "man:smb.conf(5)" ];
