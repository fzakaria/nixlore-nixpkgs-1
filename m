From: "Florian Sesser" <florian@leastauthority.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Tahoe-LAFS service definition: Add comment about tcp6 socket
Date: Wed, 14 May 2025 21:33:49 +0000
Message-ID: <407172.patch.9d68d5abc074@nixpkgs.nixlore.dev>
In-Reply-To: <407172@nixpkgs.nixlore.dev>
References: <407172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407172/commits/9d68d5abc074f041f89d8fe1a3cbd35664e38256
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tcp6 socket handles ipv4 connections as well, so this
is a dual-stack configuration instead of the earlier ipv4-only
config.
---
 nixos/modules/services/network-filesystems/tahoe.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index 76281c2c5db4..d0c689ad8131 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -197,6 +197,7 @@ in
 
               [node]
               nickname = ${settings.nickname}
+              # tcp6 means a tcp6 socket - those handle both, ipv4 and ipv6 connections.
               tub.port = tcp6:${toString settings.tub.port}
               ${lib.optionalString (settings.tub.location != null) "tub.location = ${settings.tub.location}"}
             '';
