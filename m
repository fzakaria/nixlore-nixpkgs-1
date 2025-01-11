From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] IT FUCKIN WORKKKKKKSSSSS
Date: Sat, 11 Jan 2025 17:30:39 +0000
Message-ID: <372991.patch.405db05ea8c9@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/405db05ea8c95b83c556913b62e58cadc43ff337
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 41 ++++++++++++++-----------------
 1 file changed, 18 insertions(+), 23 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 7fe56f574fe7..17d739253615 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,11 +7,23 @@ let
 
   text = ''
     #!/bin/bash
-    export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e
+    export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
     export "STORE_PATH"="$(dirname "$(readlink -f "$(which WarThunder)")")"
     echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
-    cd "$ACES64_DIR"
+    cd "$STORE_PATH/War-Thunder-086d99e"
+    echo "Installing launcher, bpreport, and selfupdater scripts to the user directory"
+    install -m755 -D launcher "$ACES64_DIR/launcher"
+    install -m755 -D gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
+    install -m755 -D bpreport "$ACES64_DIR/bpreport"
+
+    cp ca-bundle.crt "$ACES64_DIR/ca-bundle.crt"
+    cp launcherr.dat "$ACES64_DIR/launcherr.dat"
+    cp libsciter-gtk.so "$ACES64_DIR/libsciter-gtk.so"
+    cp libsteam_api.so "$ACES64_DIR/libsteam_api.so"
+    cp package.blk "$ACES64_DIR/package.blk"
+    cp yupartner.blk "$ACES64_DIR/yupartner.blk"
+
 
 
     echo "Check for home directory, create if not present."
@@ -19,34 +31,17 @@ let
     if [ ! -d "$ACES64_DIR" ]; then
       echo "Directory not found."
       mkdir -p "$ACES64_DIR"
+      cd "$ACES64_DIR"
+      echo "Directory created and CD'ed, linking contents from store."
 
-      echo "Directory created, linking contents from store."
-
-    for file in "$STORE_PATH"/*; do
-        filename=$(basename "$file")
-        dest="$ACES64_DIR/$filename"
-
-            if [ ! -L "$dest" ] || [ "$(readlink "$dest")" != "$file" ]; then
-
-            ln -s "$file" "$dest"
-
-            echo "$filename linked, DEBUG::: validating results."
-
-            if [ ! -e "$ACES64_DIR/$filename" ]; then
-              echo "FATAL Error: Link creation for $file failure, breaking."
-              exit 1
-            else
-              echo "Linked $file is valid and exists, proceeding."
-          fi
-        fi
-   done
       else
         echo "Directory already exists, no actions taken, proceeding."
     fi
 
+    cd "$ACES64_DIR" || { echo "cd command rejected, breaking"; exit 1; }
     echo "DEBUG::: Changing root directory to $ACES64_DIR"
+    echo "DEBUG::: Where the fuck am i. $PWD"
 
-    cd "$ACES64_DIR" || { echo "cd command rejected, breaking"; exit 1; }
     bash  -c '$ACES64_DIR/launcher'
     '';}; in
 stdenv.mkDerivation rec {
