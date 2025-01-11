From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] refactored some shit to try a different method
Date: Sat, 11 Jan 2025 17:31:28 +0000
Message-ID: <372991.patch.d59f212abb24@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/d59f212abb24cc80c5912cc56c6b56e6a1dcfc4e
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 29 ++++++++++++-----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 10c9fe5e8899..e23c2ff7bcb8 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -80,7 +80,16 @@ stdenv.mkDerivation rec {
 libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib remarkable2-toolchain glib gtk3 xorg.libX11 xorg.libXrandr];
 
 
-  installPhase = ''
+  installPhase = let
+
+  desktopItem = makeDesktopItem {
+    name = "War-Thunder";
+    exec = "acesx86_64";
+    icon = "launcher";
+    desktopName = "War Thunder";
+    genericName = "War Thunder";
+    categories = [ "Game" ];
+    }; in ''
   runHook preInstall
     mkdir -p $out/${pname}-${version}
     mkdir -p $out/share/pixmaps
@@ -129,27 +138,13 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     install -m755 -D launcher $out/bin
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
+    echo "INFO: Done, installing desktop entry."
+    install -m755 -D ${desktopItem}/share/applications/${name}.desktop $out/share/${name}.desktop
     echo "INFO: Done"
 
   runHook postInstall
   '';
 
-  postInstallPhase = let
-
-  desktopItem = makeDesktopItem {
-    name = "War-Thunder";
-    exec = "acesx86_64";
-    icon = "launcher";
-    desktopName = "War Thunder";
-    genericName = "War Thunder";
-    categories = [ "Game" ];
-    }; in ''
-
-    mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/${name}.desktop $out/share/${name}.desktop
-
-'';
-
 
   meta = with lib; {
     homepage = "https://warthunder.com/";
