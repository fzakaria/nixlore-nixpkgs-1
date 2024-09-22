From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/64] nixos/sane: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:36 +0000
Message-ID: <343796.patch.a210eed360d0@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/a210eed360d0b26d61f53d09920a6214b1d4ac54
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 98207ada78c3..ead57514f1fd 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -175,9 +175,11 @@ in
       users.groups.scanner.gid = config.ids.gids.scanner;
       networking.firewall.allowedUDPPorts = lib.mkIf config.hardware.sane.openFirewall [ 8612 ];
 
-      systemd.tmpfiles.rules = [
-        "d /var/lock/sane 0770 root scanner - -"
-      ];
+      systemd.tmpfiles.settings."10-sane"."/var/lock/sane".d = {
+        user = "root";
+        group = "scanner";
+        mode = "0770";
+      };
     })
 
     (lib.mkIf config.services.saned.enable {
