From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/64] nixos/lxd: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:56 +0000
Message-ID: <343796.patch.7335f0b5659b@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/7335f0b5659b57cfc54d64ef88f7e568899e4635
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxd.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index bdcd60a0560f..7f8cbd112e82 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -148,7 +148,11 @@ in {
     # Note: the following options are also declared in virtualisation.lxc, but
     # the latter can't be simply enabled to reuse the formers, because it
     # does a bunch of unrelated things.
-    systemd.tmpfiles.rules = [ "d /var/lib/lxc/rootfs 0755 root root -" ];
+    systemd.tmpfiles.settings."10-lxd"."/var/lib/lxc/rootfs".d = {
+      user = "root";
+      group = "root";
+      mode = "0755";
+    };
 
     security.apparmor = {
       packages = [ cfg.lxcPackage ];
