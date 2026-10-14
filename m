From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/41] affine: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:13 +0000
Message-ID: <574150.patch.bc44cbd1b8c8@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/bc44cbd1b8c8e8ef11c47814a82e9e754b3cf5f4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/af/affine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index e7b15aa8dc87..7c6f4a7eff13 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -219,6 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
         mkdir --parents $out/lib/${binName}/
         mv packages/frontend/apps/electron/out/${buildType}/${productName}-linux-${nodeArch}/{resources,LICENSE*} $out/lib/${binName}/
         install -Dm644 packages/frontend/apps/electron/resources/icons/icon_${buildType}_64x64.png $out/share/icons/hicolor/64x64/apps/${binName}.png
+        install -Dm644 packages/frontend/apps/electron/resources/affine.metainfo.xml -t $out/share/metainfo
 
         makeWrapper "${lib.getExe electron}" $out/bin/${binName} \
           --inherit-argv0 \
