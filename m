From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] revolt-desktop: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:43:15 +0000
Message-ID: <336172.patch.95da80f732f8@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/95da80f732f8d207745823dbe455452b79bb84c7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revolt-desktop/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/revolt-desktop/package.nix b/pkgs/by-name/re/revolt-desktop/package.nix
index 6a7461f3b13e..85e8ed70ab0a 100644
--- a/pkgs/by-name/re/revolt-desktop/package.nix
+++ b/pkgs/by-name/re/revolt-desktop/package.nix
@@ -47,19 +47,19 @@
 
           mkdir -p $out/bin $out/share/{applications,revolt-desktop}
 
-          cp -a ${final.appimageContents}/{locales,resources} $out/share/${pname}
-          cp -a ${final.appimageContents}/revolt-desktop.desktop $out/share/applications/${pname}.desktop
+          cp -a ${final.appimageContents}/{locales,resources} $out/share/revolt-desktop
+          cp -a ${final.appimageContents}/revolt-desktop.desktop $out/share/applications/revolt-desktop.desktop
           cp -a ${final.appimageContents}/usr/share/icons $out/share/icons
 
-          substituteInPlace $out/share/applications/${pname}.desktop \
-            --replace 'Exec=AppRun' 'Exec=${pname}'
+          substituteInPlace $out/share/applications/revolt-desktop.desktop \
+            --replace 'Exec=AppRun' 'Exec=revolt-desktop'
 
           runHook postInstall
         '';
 
         postFixup = ''
-          makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-            --add-flags $out/share/${pname}/resources/app.asar \
+          makeWrapper ${electron}/bin/electron $out/bin/revolt-desktop \
+            --add-flags $out/share/revolt-desktop/resources/app.asar \
             --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}"
         '';
       }
@@ -77,7 +77,7 @@
 
           mkdir -p "$out/Applications/" "$out/bin/"
           mv Revolt.app "$out/Applications/"
-          makeWrapper "$out/Applications/Revolt.app/Contents/MacOS/Revolt" "$out/bin/${pname}"
+          makeWrapper "$out/Applications/Revolt.app/Contents/MacOS/Revolt" "$out/bin/revolt-desktop"
 
           runHook postInstall
         '';
