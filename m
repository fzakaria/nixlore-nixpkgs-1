From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mx-puppet-discord: remove reference to python2
Date: Fri, 21 Mar 2025 00:51:58 +0000
Message-ID: <391707.patch.3450d8ba82c5@nixpkgs.nixlore.dev>
In-Reply-To: <391707@nixpkgs.nixlore.dev>
References: <391707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391707/commits/3450d8ba82c5600bd19e2d96f8d69df0a6264030
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.nodejs_18 uses python311, which means pkgs.python2 will never be used
---
 pkgs/servers/mx-puppet-discord/node-composition.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mx-puppet-discord/node-composition.nix b/pkgs/servers/mx-puppet-discord/node-composition.nix
index 12460bea17a1..e7922d509acb 100644
--- a/pkgs/servers/mx-puppet-discord/node-composition.nix
+++ b/pkgs/servers/mx-puppet-discord/node-composition.nix
@@ -13,7 +13,6 @@ let
     inherit (pkgs)
       stdenv
       lib
-      python2
       runCommand
       writeTextFile
       writeShellScript
