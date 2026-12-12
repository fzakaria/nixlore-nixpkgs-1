From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: disable update notification
Date: Sat, 12 Dec 2026 17:23:44 +0000
Message-ID: <601431.patch.9382300d6454@nixpkgs.nixlore.dev>
In-Reply-To: <601431@nixpkgs.nixlore.dev>
References: <601431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601431/commits/9382300d64547af10946123ad03cce1bfe903a36
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1142a216ed4f..2a2ad5628d0d 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -202,6 +202,7 @@ in
                     NB_LOG_LEVEL = client.logLevel;
                     NB_SERVICE = client.service.name;
                     NB_WIREGUARD_PORT = toString client.port;
+                    NB_DISABLE_UPDATE_SETTINGS = toString true;
                   } // optionalAttrs (client.dns-resolver.address != null) {
                     NB_DNS_RESOLVER_ADDRESS = "''${client.dns-resolver.address}:''${toString client.dns-resolver.port}";
                   }
