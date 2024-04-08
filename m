From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/samba: add services.samba.smbd.enable option
Date: Mon, 08 Apr 2024 21:48:15 +0000
Message-ID: <302681.patch.2c82a45a5537@nixpkgs.nixlore.dev>
In-Reply-To: <302681@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681/commits/2c82a45a5537cd098c800679d0c9785fd40914fe
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/samba.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 6e1c6f7b3c3e..e36430f5335b 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -98,6 +98,12 @@ in
         '';
       };
 
+      smbd.enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc "Whether to enable Samba's smbd daemon.";
+      };
+
       nmbd.enable = mkOption {
         type = types.bool;
         default = true;
@@ -193,7 +199,7 @@ in
           # Refer to https://github.com/samba-team/samba/tree/master/packaging/systemd
           # for correct use with systemd
           services = {
-            samba-smbd = daemonService "smbd" "";
+            samba-smbd = mkIf cfg.smbd.enable (daemonService "smbd" "");
             samba-nmbd = mkIf cfg.nmbd.enable (daemonService "nmbd" "");
             samba-winbindd = mkIf cfg.winbindd.enable (daemonService "winbindd" "");
           };
