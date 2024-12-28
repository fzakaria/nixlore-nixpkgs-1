From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/wireguard-networkd: only set PresharedKey credential when given a file
Date: Sat, 28 Dec 2024 00:45:55 +0000
Message-ID: <368684.patch.e7e42de5a7f0@nixpkgs.nixlore.dev>
In-Reply-To: <368684@nixpkgs.nixlore.dev>
References: <368684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368684/commits/e7e42de5a7f03e272b677f754f7a75ac968d8266
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes an oversight in the initial implementation
of using systemd credentials in 6bc8dcc6308d33a0034b3d5afdfa9c9b23a1de80
that would cause a warning to be logged about a missing credential
when presharedKeyFile wasn't set.
---
 nixos/modules/services/networking/wireguard-networkd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index ad7de97f1e5a..bcd2e9cf5b52 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -61,7 +61,8 @@ let
     interfaceName: peer:
     removeNulls {
       PublicKey = peer.publicKey;
-      PresharedKey = "@${presharedKeyCredential interfaceName peer}";
+      PresharedKey =
+        if peer.presharedKeyFile == null then null else "@${presharedKeyCredential interfaceName peer}";
       AllowedIPs = peer.allowedIPs;
       Endpoint = peer.endpoint;
       PersistentKeepalive = peer.persistentKeepalive;
