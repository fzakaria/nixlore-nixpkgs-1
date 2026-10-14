From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/41] rapidraw: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:42 +0000
Message-ID: <574150.patch.fcaf7ce49fea@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/fcaf7ce49fea264ab916024931335b2e5d55c2c5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ra/rapidraw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 44bc452cda76..2b4a384c82cf 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -160,6 +160,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # Patch the .desktop file to set the Categories field
       sed -i '/^Categories=/c\Categories=Graphics;Photography' "$out/share/applications/RapidRAW.desktop"
 
+      install -Dm644 data/io.github.CyberTimon.RapidRAW.metainfo.xml -t $out/share/metainfo
+
       # Ensure the resources directory exists before linking
       mkdir -p $out/lib/RapidRAW/resources
 
