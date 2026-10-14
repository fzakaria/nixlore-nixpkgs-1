From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/41] pandora-launcher-unwrapped: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:41 +0000
Message-ID: <574150.patch.22b5c86a432c@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/22b5c86a432c545d7d68f13353763f04ab994b7a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 24f2346447a7..637a8ed56c2f 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -104,6 +104,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       magick -background none package/windows.svg -resize "$geometry" \
         "$out/share/icons/hicolor/$geometry/apps/pandora_launcher.png"
     done
+
+    install -Dm644 package/flatpak/com.moulberry.PandoraLauncher.metainfo.xml -t $out/share/metainfo
   '';
 
   doInstallCheck = true;
