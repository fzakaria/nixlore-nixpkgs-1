From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] xnode user has complete control of the system due to nopasswd sudoers/wheel, so trust for nix daemon.
Date: Mon, 05 Aug 2024 04:07:19 +0000
Message-ID: <332392.patch.a24195743468@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/a24195743468f38979e64d23ca465f3d397beb06
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/netboot.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/systems/netboot.nix b/systems/netboot.nix
index ed5971346084..83eabdd236a4 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -6,6 +6,7 @@ let
     ];
     config = {
       nix.settings.experimental-features = [ "nix-command" "flakes" ];
+      nix.settings.trusted-users = [ "root" "xnode" ];
       documentation = {
         nixos = {
           enable = false;
@@ -43,6 +44,7 @@ let
                               imports=[./hardware-configuration.nix] ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/config.nix) /var/lib/openmesh-xnode-admin/config.nix ++ lib.optional (builtins.pathExists /var/lib/openmesh-xnode-admin/xnodeos) /var/lib/openmesh-xnode-admin/xnodeos/repo/modules/services/openmesh/xnode/admin.nix ;
                               config = {
                                 nix.settings.experimental-features = [ "nix-command" "flakes" ];
+                                nix.settings.trusted-users = [ "root" "xnode" ];
                                 boot.loader.grub.enable=false;
                                 services.openmesh.xnode.admin = {
                                   enable = true;
@@ -97,7 +99,6 @@ let
 
                               boot.initrd = {
                                 availableKernelModules = [
-                                  # To mount /nix/store
                                   "squashfs"
                                   "overlay"
                                 ];
