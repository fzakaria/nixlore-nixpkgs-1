From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/42] pokefinder: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:55 +0000
Message-ID: <579597.patch.930420ba00d3@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/930420ba00d3a472200f6d92af29fcca250220e5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091955.HzkLVpO9DRApwM54g2fcb_0qD5F-1vRK8ODXedVV60E@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/po/pokefinder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
index de2e4d03d1f7..aade547f313b 100644
--- a/pkgs/by-name/po/pokefinder/package.nix
+++ b/pkgs/by-name/po/pokefinder/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     install -D PokeFinder $out/bin/PokeFinder
     icoFileToHiColorTheme $src/Form/Images/pokefinder.ico pokefinder $out
+    install -Dm644 $src/Form/io.github.admiral_fish.pokefinder.appdata.xml -t $out/share/metainfo
   ''
   + ''
     runHook postInstall
