From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] s
Date: Sat, 11 Jan 2025 17:31:04 +0000
Message-ID: <372991.patch.74378d3a2185@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/74378d3a21853c5d84c9e363428f00f27b24a67b
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index cd9e9cee297c..8a970ff4a7e9 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -29,13 +29,13 @@ let
     echo "Installing launcher, bpreport, and selfupdater scripts to the user directory"
 
     install -m755 -D \
-    "$STORE_PATH"/launcher "$ACES64_DIR/launcher"
+    "$STORE_PATH"/War-Thunder-086d99e/launcher "$ACES64_DIR/launcher"
 
     install -m755 -D \
-    "$STORE_PATH"/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
+    "$STORE_PATH"/War-Thunder-086d99e/gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
 
     install -m755 -D \
-    "$STORE_PATH"/bpreport "$ACES64_DIR/bpreport"
+    "$STORE_PATH"/War-Thunder-086d99e/bpreport "$ACES64_DIR/bpreport"
 
     cp ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
     cp launcherr.dat "$ACES64_DIR/launcherr.dat"
@@ -134,7 +134,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     touch store_path.sh
 
     chmod +x store_path.sh
-    mv store_path.sh $out/${pname}-${version}/store_path
+    install -m755 -D store_path.sh $out/${pname}-${version}/store_path
     ln -sf $out/${pname}-${version}/store_path.sh $out/bin/store_path.sh
 
     install -m755 -D gaijin_selfupdater "$out/bin"
