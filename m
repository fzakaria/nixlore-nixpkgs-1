From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] s
Date: Sat, 11 Jan 2025 17:31:00 +0000
Message-ID: <372991.patch.c9dae7cc3269@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/c9dae7cc3269066af9f360fab7f8e21e657b4789
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 3b8ffe4eef2e..dec4d63dbaa1 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,8 +7,8 @@ let
 
   text = ''
     #!/bin/bash
-    export "STORE_PATH"="$(dirname "$(readlink -f "$(which acesx86_64)")")"
-    echo "$STORE_PATH/../War-Thunder-086d99e"
+    export "STORE_PATH"="$(dirname "$(readlink -f "$(which store_path.sg)")")"
+    echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
     echo "Check for home directory, create if not present."
     export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
@@ -130,12 +130,13 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     fi
     echo "INFO: sym linking aces to WarThunder for purposes of desktop execution."
     ln -s ${acesx86_64}/bin/acesx86_64 $out/bin/WarThunder
+
     touch store_path.sh
+
     chmod +x store_path.sh
-    cp store_path.sh $out/bin/store_path.sh
-    cp store_path.sh $out/${pname}-${version}/store_path
-    ln -sf $out/bin/store_path.sh $out/${pname}-${version}/store_path.sh
-    ln -sf launcher "$out/bin/launcher"
+    cp -f store_path.sh $out/${pname}-${version}/store_path
+    ln -sf $out/${pname}-${version}/store_path.sh $out/bin/store_path.sh
+
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
 
