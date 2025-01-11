From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] s
Date: Sat, 11 Jan 2025 17:30:45 +0000
Message-ID: <372991.patch.ec0cb208efef@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/ec0cb208efefe1efadc602ba1b8fcd5517e56d36
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 5b84d00b3490..408423465927 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,11 +7,25 @@ let
 
   text = ''
     #!/bin/bash
-    export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
     export "STORE_PATH"="$(dirname "$(readlink -f "$(which WarThunder)")")"
     echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
-    cd "$STORE_PATH/War-Thunder-086d99e"
+    echo "Check for home directory, create if not present."
+    export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
+
+    if [ ! -d "$HOME/.aces64/War-Thunder-086d99e" ]; then
+
+      echo "DEBUG::: Directory not found. Fuck."
+
+      mkdir -p "$$HOME/.aces64/War-Thunder-086d99e"
+      cd "$HOME/.aces64/War-Thunder-086d99e"
+
+      echo "DEBUG::: Directory created and CD'ed."
+      echo "DEBUG::: Setting Enviroment variables for runtime again."
+      export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
+      else
+        echo "DEBUG::: Directory exits, fucking good.."
+    fi
     echo "Installing launcher, bpreport, and selfupdater scripts to the user directory"
     install -m755 -D launcher "$ACES64_DIR/launcher"
     install -m755 -D gaijin_selfupdater "$ACES64_DIR/gaijin_selfupdater"
@@ -26,17 +40,7 @@ let
 
 
 
-    echo "Check for home directory, create if not present."
-
-    if [ ! -d "$ACES64_DIR" ]; then
-      echo "Directory not found."
-      mkdir -p "$ACES64_DIR"
-      cd "$ACES64_DIR"
-      echo "Directory created and CD'ed, linking contents from store."
 
-      else
-        echo "Directory already exists, no actions taken, proceeding."
-    fi
 
     cd "$ACES64_DIR" || { echo "cd command rejected, breaking"; exit 1; }
     echo "DEBUG::: Changing root directory to $ACES64_DIR"
