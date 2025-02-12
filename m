From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gossip: set update script
Date: Wed, 12 Feb 2025 15:54:59 +0000
Message-ID: <381492.patch.13687235fcee@nixpkgs.nixlore.dev>
In-Reply-To: <381492@nixpkgs.nixlore.dev>
References: <381492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381492/commits/13687235fcee4d3078bcc0cda5708f0d87fc60c7
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gossip/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index e97f13075ca9..8f8d5f4d9058 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -16,6 +16,7 @@
   stdenv,
   wayland,
   wayland-scanner,
+  nix-update-script,
   xorg,
 }:
 
@@ -130,6 +131,8 @@ rustPlatform.buildRustPackage rec {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Desktop client for nostr, an open social media protocol";
     downloadPage = "https://github.com/mikedilger/gossip/releases/tag/${version}";
