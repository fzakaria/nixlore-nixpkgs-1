From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] nixos/l2tp: fix service dependencies
Date: Mon, 22 Jan 2024 05:30:41 +0000
Message-ID: <282795.patch.0182d6626fb1@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/0182d6626fb1068769d53f6ebf938b29b8fa1127
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although we don't really know if network-online.target is actually
necessary in the first place, it seems to be authorial intent to be
after it.
---
 nixos/modules/services/networking/xl2tpd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/xl2tpd.nix b/nixos/modules/services/networking/xl2tpd.nix
index 7d2595707612..e98ddd74b4f9 100644
--- a/nixos/modules/services/networking/xl2tpd.nix
+++ b/nixos/modules/services/networking/xl2tpd.nix
@@ -100,6 +100,7 @@ with lib;
     in {
       description = "xl2tpd server";
 
+      after    = [ "network-online.target" ];
       requires = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
