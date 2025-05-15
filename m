From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: adding StartupWMClass to .desktop file
Date: Thu, 15 May 2025 02:14:55 +0000
Message-ID: <407151.r2841978807@nixpkgs.nixlore.dev>
In-Reply-To: <407151@nixpkgs.nixlore.dev>
References: <407151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407151#pullrequestreview-2841978807
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, could we potentially use `makeDesktopItem`? I think that would be cleaner. Could you also provide a very brief sentence for why you want this included or what issue this fixes? Thanks!

Something like this might work:

```patch
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 8d114601d7..4c93205019 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -12,6 +12,7 @@
   libpulseaudio,
   libva,
   libxkbcommon,
+  makeDesktopItem,
   makeShellWrapper,
   minizip,
   nss,
@@ -39,6 +40,15 @@ let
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
 
@@ -132,11 +142,8 @@ buildFHSEnv {
 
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
```
