From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/41] gossip: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:26 +0000
Message-ID: <574150.patch.c788c0b324d6@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/c788c0b324d6bcb45fbab61f6de7f04b04332c20
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/go/gossip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 32a8afee5a38..d3cf0fa25a2c 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -91,6 +91,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp $src/logo/gossip.png $out/logo/gossip.png
     mkdir -p $out/share/icons/hicolor/128x128/apps
     ln -s $out/logo/gossip.png $out/share/icons/hicolor/128x128/apps/gossip.png
+    install -Dm644 packaging/flatpak/com.mikedilger.gossip.metainfo.xml -t $out/share/metainfo
   '';
 
   postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
