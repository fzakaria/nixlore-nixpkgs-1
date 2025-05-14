From: "samhatter" <sammyvincent2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plex-desktop: adding StartupWMClass to .desktop file
Date: Wed, 14 May 2025 20:11:34 +0000
Message-ID: <407151.patch.cf0b15a4b6c4@nixpkgs.nixlore.dev>
In-Reply-To: <407151@nixpkgs.nixlore.dev>
References: <407151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407151/commits/cf0b15a4b6c4bcebffa7ee2309d8126a1a089ea7
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 6dae4b0a9212..aa415c458fb5 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -13,6 +13,7 @@
   libva,
   libxkbcommon,
   libxml2_13,
+  makeDesktopItem,
   makeShellWrapper,
   minizip,
   nss,
@@ -40,6 +41,15 @@ let
     platforms = [ "x86_64-linux" ];
     mainProgram = "plex-desktop";
   };
+  desktopItem = makeDesktopItem {
+    name = "plex-desktop";
+    desktopName = "Plex";
+    exec = "plex-desktop";
+    icon = "${plex-desktop}/meta/gui/icon.png";
+    terminal = false;
+    categories = [ "AudioVideo" ];
+    startupWMClass = "Plex";
+  };
   plex-desktop = stdenv.mkDerivation {
     inherit pname version meta;
 
@@ -133,11 +143,8 @@ buildFHSEnv {
 
   extraInstallCommands = ''
     mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
-    install -m 444 -D ${plex-desktop}/meta/gui/plex-desktop.desktop $out/share/applications/plex-desktop.desktop
-    substituteInPlace $out/share/applications/plex-desktop.desktop \
-      --replace-fail \
-      'Icon=''${SNAP}/meta/gui/icon.png' \
-      'Icon=${plex-desktop}/meta/gui/icon.png'
+    install -m 444 -D ${desktopItem}/share/applications/plex-desktop.desktop $out/share/applications/plex-desktop.desktop
+    install -m 444 -D ${plex-desktop}/meta/gui/icon.png $out/share/icons/hicolor/scalable/apps/plex-desktop.png
   '';
 
   runScript = writeShellScript "plex-desktop.sh" ''
