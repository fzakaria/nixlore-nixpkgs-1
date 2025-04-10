From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altus: correct icon filename
Date: Thu, 10 Apr 2025 17:55:10 +0000
Message-ID: <397763.patch.266cda9c5cd6@nixpkgs.nixlore.dev>
In-Reply-To: <397763@nixpkgs.nixlore.dev>
References: <397763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397763/commits/266cda9c5cd6c74b8c16624d6bcdafcc0a99bfec
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream `Altus.desktop` file contains the line `Icon=Altus`.
So the application icon should be installed to `.../Altus.png`.
---
 pkgs/by-name/al/altus/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index 0312e2001eb3..f45196542f99 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -25,10 +25,9 @@ appimageTools.wrapType2 {
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/Altus.desktop $out/share/applications/altus.desktop
-    install -m 444 -D ${appimageContents}/Altus.png \
-      $out/share/icons/hicolor/scalable/apps/altus.png
-    substituteInPlace $out/share/applications/altus.desktop \
+    install -Dm 644 ${appimageContents}/Altus.desktop -t $out/share/applications
+    install -Dm 644 ${appimageContents}/Altus.png -t $out/share/icons/hicolor/256x256/apps
+    substituteInPlace $out/share/applications/Altus.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=altus'
     wrapProgram "$out/bin/altus" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
