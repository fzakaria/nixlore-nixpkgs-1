From: "Jairo Llopis" <973709+yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/73] joplin-desktop: fix desktop assets path
Date: Fri, 25 Apr 2025 18:55:04 +0000
Message-ID: <401842.patch.bc3375196af1@nixpkgs.nixlore.dev>
In-Reply-To: <401842@nixpkgs.nixlore.dev>
References: <401842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401842/commits/bc3375196af1aad1aef766366d929665f0dfff2b
X-GitHub-Login: ofalvai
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
