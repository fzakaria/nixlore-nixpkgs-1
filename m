From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/64] nixos/xe-guest-utilities: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:01 +0000
Message-ID: <343796.patch.ee250efe6c4f@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/ee250efe6c4f10ed506d90520dd01af7c453f8c6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/xe-guest-utilities.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/xe-guest-utilities.nix b/nixos/modules/virtualisation/xe-guest-utilities.nix
index 9bc68c0a3d7d..132fdeb2890e 100644
--- a/nixos/modules/virtualisation/xe-guest-utilities.nix
+++ b/nixos/modules/virtualisation/xe-guest-utilities.nix
@@ -9,7 +9,7 @@ in {
   };
   config = lib.mkIf cfg.enable {
     services.udev.packages = [ pkgs.xe-guest-utilities ];
-    systemd.tmpfiles.rules = [ "d /run/xenstored 0755 - - -" ];
+    systemd.tmpfiles.settings."10-xe-guest-utilities"."/run/xenstored".d.mode = "0755";
 
     systemd.services.xe-daemon = {
       description = "xen daemon file";
