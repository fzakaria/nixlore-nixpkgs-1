From: "Jairo Llopis" <973709+yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] joplin-desktop: fix desktop assets path
Date: Mon, 20 Jan 2025 08:59:21 +0000
Message-ID: <375286.patch.bc3375196af1@nixpkgs.nixlore.dev>
In-Reply-To: <375286@nixpkgs.nixlore.dev>
References: <375286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375286/commits/bc3375196af1aad1aef766366d929665f0dfff2b
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index dc953f8dc1fa..2fcab1654d77 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -61,8 +61,8 @@ let
     extraInstallCommands = ''
       wrapProgram $out/bin/joplin-desktop \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-      install -Dm644 ${appimageContents}/@joplinapp-desktop.desktop $out/share/applications/joplin.desktop
-      install -Dm644 ${appimageContents}/@joplinapp-desktop.png $out/share/pixmaps/joplin.png
+      install -Dm644 ${appimageContents}/joplin.desktop $out/share/applications/joplin.desktop
+      install -Dm644 ${appimageContents}/joplin.png $out/share/pixmaps/joplin.png
       substituteInPlace $out/share/applications/joplin.desktop \
         --replace-fail 'Exec=AppRun' 'Exec=joplin-desktop'
     '';
