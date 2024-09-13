From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/wireguard-networkd: add assertion for type == "wireguard"
Date: Fri, 13 Sep 2024 20:30:57 +0000
Message-ID: <341663.patch.3896639b27d8@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663/commits/3896639b27d81da3c5cb0a6fff5bfc8a42649bc5
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard-networkd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index ad7de97f1e5a..1cea1e0acdd2 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -186,6 +186,10 @@ in
             assertion = interface.interfaceNamespace == null;
             message = "networking.wireguard.interfaces.${name}.interfaceNamespace cannot be used with networkd.";
           }
+          {
+            assertion = interface.type == "wireguard";
+            message = "networking.wireguard.interfaces.${name}.type value must be \"wireguard\" when used with networkd.";
+          }
         ]
         ++ flip concatMap interface.ips (ip: [
           # IP assertions
