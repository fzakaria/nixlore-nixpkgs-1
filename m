From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plex-desktop: use --replace-fail everywhere
Date: Sat, 29 Jun 2024 15:15:42 +0000
Message-ID: <323397.patch.1ee322950d17@nixpkgs.nixlore.dev>
In-Reply-To: <323397@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397/commits/1ee322950d17d7e026664eeef6c71722cd2f28a5
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 5e015d4ac90c..50080c0153c9 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -128,7 +128,7 @@ buildFHSEnv {
       mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
       install -m 444 -D ${plex-desktop}/meta/gui/plex-desktop.desktop $out/share/applications/plex-desktop.desktop
       substituteInPlace $out/share/applications/plex-desktop.desktop \
-        --replace-warn \
+        --replace-fail \
         'Icon=''${SNAP}/meta/gui/icon.png' \
         'Icon=${plex-desktop}/meta/gui/icon.png' \
         --replace-fail \
