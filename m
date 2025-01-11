From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] s
Date: Sat, 11 Jan 2025 17:30:46 +0000
Message-ID: <372991.patch.dc5e2d9089c0@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/dc5e2d9089c0069fdf0cab99fd46eaab39b2a793
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 408423465927..3749ecd23dc0 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -112,10 +112,16 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
       --set-rpath ${libPath} gaijin_selfupdater
     echo "DEBUG::: Done, proceeding."
 
+    install -m755 -D launcher.ico $out/share/pixmaps/launcher.png
     echo "DEBUG::: Installing the fucking desktop file"
     mkdir -p "$out/share/applications"
-    cp -r "${desktopItem}/share/applications"* "$out/share/applications"
-    install -m755 -D launcher.ico $out/share/pixmaps/launcher.png
+    cp -rf "${desktopItem}/share/applications"* "$out/share/applications"
+    if [ ! -f $out/share/applications/WarThunder.desktop ]; then
+      echo "FATAL ERROR: DEBUG::: Fucking desktop file wasnt copied right again, breaking"
+      exit 1
+    else
+      echo "INFO: desktop file installed."
+    fi
   runHook postInstall
   '';
 
