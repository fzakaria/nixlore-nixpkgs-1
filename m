From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/activatable-script: drop nettools dependency
Date: Fri, 04 Jul 2025 03:49:50 +0000
Message-ID: <422270.patch.3beaa4d28876@nixpkgs.nixlore.dev>
In-Reply-To: <422270@nixpkgs.nixlore.dev>
References: <422270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422270/commits/3beaa4d2887604e46000cb5eac26177557fa6891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hostname is not set over nettools since d300940637a7.
---
 nixos/modules/system/activation/activation-script.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index d398c6069e71..60f599ae8e22 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -90,7 +90,6 @@ let
       getent
       stdenv.cc.libc # nscd in update-users-groups.pl
       shadow
-      nettools # needed for hostname
       util-linux # needed for mount and mountpoint
     ];
 
