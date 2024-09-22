From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/64] nixos/libvirtd: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:00 +0000
Message-ID: <343796.patch.886360afcb8a@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/886360afcb8a429471c30b41892ad103c91a2ce1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 72c2a2ef5551..b4f5b6312262 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -524,13 +524,13 @@ in
     # https://libvirt.org/daemons.html#monolithic-systemd-integration
     systemd.sockets.libvirtd.wantedBy = [ "sockets.target" ];
 
-    systemd.tmpfiles.rules = let
+    systemd.tmpfiles.settings."10-libvirtd"."/var/lib/qemu/vhost-user"."L+".argument = let
       vhostUserCollection = pkgs.buildEnv {
         name = "vhost-user";
         paths = cfg.qemu.vhostUserPackages;
         pathsToLink = [ "/share/qemu/vhost-user" ];
       };
-    in [ "L+ /var/lib/qemu/vhost-user - - - - ${vhostUserCollection}/share/qemu/vhost-user" ];
+    in "${vhostUserCollection}/share/qemu/vhost-user";
 
     security.polkit = {
       enable = true;
