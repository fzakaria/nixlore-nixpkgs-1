From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] nixos/samba: order after network-online.target
Date: Mon, 22 Jan 2024 05:30:45 +0000
Message-ID: <282795.patch.6be7400b2ad8@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/6be7400b2ad8da306e8292b73d8a9473c40a7d8d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the commit message on 50df42f0f314ca423ee299b8dc866fc3b189799b,
depending on network-online.target is definitely intentional and
potentially fixes real issues.

I *think* sticking it on the target should work fine, because the
services are brought in by the target, and if the target itself is
After=, that dependency relation should hold.
---
 nixos/modules/services/network-filesystems/samba.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index ef368ddbeefd..412fcc032d10 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -216,7 +216,7 @@ in
         systemd = {
           targets.samba = {
             description = "Samba Server";
-            after = [ "network.target" ];
+            after = [ "network-online.target" ];
             wants = [ "network-online.target" ];
             wantedBy = [ "multi-user.target" ];
           };
