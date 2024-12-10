From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: add iptables/nftables package to path
Date: Tue, 10 Dec 2024 15:14:48 +0000
Message-ID: <363949.patch.06dab7ca1af5@nixpkgs.nixlore.dev>
In-Reply-To: <363949@nixpkgs.nixlore.dev>
References: <363949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363949/commits/06dab7ca1af5088d3aa7178d38abe25d299c072c
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes broken routing capabilities of netbird.
---
 nixos/modules/services/networking/netbird.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index d39c373dbc94..c90553cbcb5e 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -141,7 +141,10 @@ in
               after = [ "network.target" ];
               wantedBy = [ "multi-user.target" ];
 
-              path = with pkgs; [ openresolv ];
+              path = [
+                config.networking.firewall.package
+                pkgs.openresolv
+              ];
 
               inherit environment;
 
