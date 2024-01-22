From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/33] nixos/tarsnap: fix tarsnap under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:32 +0000
Message-ID: <282795.patch.b2b9687a4edd@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/b2b9687a4edd8b39d7de8558440e3f025cd2ae84
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/tarsnap.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
index 9e1db23ca22a..3c018b94c6df 100644
--- a/nixos/modules/services/backup/tarsnap.nix
+++ b/nixos/modules/services/backup/tarsnap.nix
@@ -355,6 +355,7 @@ in
 
       (mapAttrs' (name: cfg: nameValuePair "tarsnap-restore-${name}"{
         description = "Tarsnap restore '${name}'";
+        after       = [ "network-online.target" ];
         requires    = [ "network-online.target" ];
 
         path = with pkgs; [ iputils gcfg.package util-linux ];
