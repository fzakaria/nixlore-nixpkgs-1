From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] xmage: don't try to build on Hydra
Date: Thu, 07 Mar 2024 07:10:39 +0000
Message-ID: <293976.patch.f8c3a6f32622@nixpkgs.nixlore.dev>
In-Reply-To: <293976@nixpkgs.nixlore.dev>
References: <293976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293976/commits/f8c3a6f32622fcd545fc00f17596344cff08d11d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It really causes lots of pointless retries on every rebuild:
https://hydra.nixos.org/job/nixos/release-23.11/nixpkgs.xmage.x86_64-linux/all
Fortunately on nixpkgs master it's fixed now at least.
---
 pkgs/games/xmage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/xmage/default.nix b/pkgs/games/xmage/default.nix
index b6aa8e22afd2..ae61ac4543a0 100644
--- a/pkgs/games/xmage/default.nix
+++ b/pkgs/games/xmage/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     maintainers = with maintainers; [ matthiasbeyer ];
     homepage = "http://xmage.de/";
+    hydraPlatforms = []; # the current version won't succeed on Hydra
   };
 
 })
