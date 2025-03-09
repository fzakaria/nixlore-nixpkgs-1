From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joplin-desktop: specify executable name directly
Date: Sun, 09 Mar 2025 02:16:22 +0000
Message-ID: <388347.patch.ccb32eb2dd93@nixpkgs.nixlore.dev>
In-Reply-To: <388347@nixpkgs.nixlore.dev>
References: <388347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388347/commits/ccb32eb2dd93497ba409a536e4d387e63198cb38
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 0b5ac3229259..abf133146e64 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -42,7 +42,7 @@ let
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 
-  linux = appimageTools.wrapType2 rec {
+  linux = appimageTools.wrapType2 {
     inherit pname version src meta;
     nativeBuildInputs = [ makeWrapper ];
 
@@ -51,12 +51,12 @@ let
     '';
 
     extraInstallCommands = ''
-      wrapProgram $out/bin/${pname} \
+      wrapProgram $out/bin/joplin-desktop \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
       install -Dm644 ${appimageContents}/@joplinapp-desktop.desktop $out/share/applications/joplin.desktop
       install -Dm644 ${appimageContents}/@joplinapp-desktop.png $out/share/pixmaps/joplin.png
       substituteInPlace $out/share/applications/joplin.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+        --replace-fail 'Exec=AppRun' 'Exec=joplin-desktop'
     '';
   };
 
