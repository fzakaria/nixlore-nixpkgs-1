From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: fix crash at startup
Date: Mon, 19 Aug 2024 21:20:21 +0000
Message-ID: <335923.patch.a80c6de4c2f3@nixpkgs.nixlore.dev>
In-Reply-To: <335923@nixpkgs.nixlore.dev>
References: <335923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335923/commits/a80c6de4c2f32f646519b4c7bba1e4071d4c4621
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #330889

(cherry picked and adapted from commit da69826d745bdad0f2d9fc00830403387c6f3eb7)
---
 pkgs/by-name/db/dbeaver-bin/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index 4f516930c313..00e718c47001 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -6,6 +6,9 @@
 , gnused
 , autoPatchelfHook
 , wrapGAppsHook3
+, gtk3
+, glib
+, swt
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -46,7 +49,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r * $out/opt/dbeaver
     makeWrapper $out/opt/dbeaver/dbeaver $out/bin/dbeaver \
       --prefix PATH : "${openjdk17}/bin" \
-      --set JAVA_HOME "${openjdk17.home}"
+      --set JAVA_HOME "${openjdk17.home}" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          swt
+          gtk3
+          glib
+        ]
+      }"
+
 
     mkdir -p $out/share/icons/hicolor/256x256/apps
     ln -s $out/opt/dbeaver/dbeaver.png $out/share/icons/hicolor/256x256/apps/dbeaver.png
