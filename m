From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Fixed pathing in sysbox module
Date: Sun, 10 Dec 2023 01:07:40 +0000
Message-ID: <273241.patch.5af174ea2af9@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/5af174ea2af9898492785336b879d2b36d2376de
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/sysbox.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
index 10ffc75b2e91..350117736b91 100644
--- a/nixos/modules/virtualisation/sysbox.nix
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -31,7 +31,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       path = [ pkgs.rsync pkgs.kmod pkgs.iptables ];
-      script = "${sysbox}/bin/sysbox-mgr";
+      script = "${cfg.package}/bin/sysbox-mgr";
 
       preStart = ''
         mkdir /sbin || true
@@ -49,7 +49,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       path = [ pkgs.rsync pkgs.kmod pkgs.fuse pkgs.iptables ];
-      script = "${sysbox}/bin/sysbox-fs";
+      script = "${cfg.package}/bin/sysbox-fs";
 
       serviceConfig = {
         User = "root";
