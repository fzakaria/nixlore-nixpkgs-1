From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/64] nixos/lxc: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:58 +0000
Message-ID: <343796.patch.17c32f3375ed@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/17c32f3375ed931a50c568d254b4255c79cfd40e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxc.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/lxc.nix b/nixos/modules/virtualisation/lxc.nix
index d1f4852cec64..61dc898bc6ad 100644
--- a/nixos/modules/virtualisation/lxc.nix
+++ b/nixos/modules/virtualisation/lxc.nix
@@ -75,7 +75,11 @@ in
     environment.etc."lxc/default.conf".text = cfg.defaultConfig;
     environment.etc."lxc/lxc-net".text = cfg.bridgeConfig;
     environment.pathsToLink = [ "/share/lxc" ];
-    systemd.tmpfiles.rules = [ "d /var/lib/lxc/rootfs 0755 root root -" ];
+    systemd.tmpfiles.settings."10-lxc"."/var/lib/lxc/rootfs".d = {
+      user = "root";
+      group = "root";
+      mode = "0755";
+    };
 
     security.apparmor.packages = [ cfg.package ];
     security.apparmor.policies = {
