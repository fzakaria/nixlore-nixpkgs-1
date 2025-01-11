From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] c
Date: Sat, 11 Jan 2025 17:30:40 +0000
Message-ID: <372991.patch.c70a40a314b7@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/c70a40a314b7dc97c30cd5c8141cd1d401cdf050
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 17d739253615..32c6eb7392be 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -73,7 +73,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
   installPhase = ''
   runHook preInstall
     mkdir -p $out/${pname}-${version}
-    mkdir -p $out/share/icons
+    mkdir -p $out/share/pixmaps
     mkdir -p $out/bin
 
     if [ -f "${acesx86_64}/bin/acesx86_64" ]; then
@@ -111,7 +111,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     echo "DEBUG::: Installing the fucking desktop file"
     mkdir -p "$out/share/applications"
     cp -r "${desktopItem}/share/applications"* "$out/share/applications"
-    install -m755 -D launcher.ico $out/share/icons/launcher.ico
+    install -m755 -D launcher.ico $out/share/pixmaps/launcher.png
   runHook postInstall
   '';
 
@@ -119,7 +119,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
   desktopItem = makeDesktopItem {
     name = "War Thunder";
     exec = "${acesx86_64}/bin/acesx86_64";
-    icon = "launcher.ico";
+    icon = "launcher";
     desktopName = "War Thunder";
     genericName = "War Thunder";
     categories = [ "Game" ];
