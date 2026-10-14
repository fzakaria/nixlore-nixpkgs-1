From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/41] spotifast: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:48 +0000
Message-ID: <574150.patch.c2d920a2ef5f@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/c2d920a2ef5f25f432fd0f0aca8f69efaeffbd5a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/sp/spotifast/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index e9f41ef81648..9cfafb8580d3 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -117,6 +117,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         $out/share/applications/spotifast.desktop
       install -Dm644 packaging/icons/spotifast.svg \
         $out/share/icons/hicolor/scalable/apps/spotifast.svg
+      install -Dm644 packaging/flatpak/rocks.spotifast.Spotifast.metainfo.xml \
+        -t $out/share/metainfo
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       app="$out/Applications/Spotifast.app/Contents"
