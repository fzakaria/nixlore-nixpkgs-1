From: "Lewis Arias" <lewisgarias@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldtk: install desktop icon in correct directory
Date: Fri, 12 Jul 2024 14:57:17 +0000
Message-ID: <326576.patch.5acdaa26a7c0@nixpkgs.nixlore.dev>
In-Reply-To: <326576@nixpkgs.nixlore.dev>
References: <326576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326576/commits/5acdaa26a7c0fa3c2d0194f048bb451988b5ff6c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38ca339cfb1ecc0b18fc4e4b2bc1a918cc8425ce)
---
 pkgs/applications/editors/ldtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
index f93e0c62e385..4e05fc2b3911 100644
--- a/pkgs/applications/editors/ldtk/default.nix
+++ b/pkgs/applications/editors/ldtk/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 'LDtk ${finalAttrs.version} installer.AppImage' $out/share/ldtk.AppImage
     makeWrapper ${appimage-run}/bin/appimage-run $out/bin/ldtk \
       --add-flags $out/share/ldtk.AppImage
-    install -Dm644 src/ldtk.png $out/share/icons/hicolor/1024x1024/apps/ldtk.png
+    install -Dm644 src/ldtk.png $out/share/icons/hicolor/512x512/apps/ldtk.png
 
     runHook postInstall
   '';
