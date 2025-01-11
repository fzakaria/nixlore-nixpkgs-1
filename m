From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] Changed to x86_64 script
Date: Sat, 11 Jan 2025 17:30:20 +0000
Message-ID: <372991.patch.4d7b2a6967bd@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/4d7b2a6967bd60b1cf1d385768bfd7c861e04ca2
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 50 ++++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 7cdbd1713075..ffa6a6acba62 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -12,14 +12,6 @@ stdenv.mkDerivation rec {
 
 #### TODO acesx86_64, re-write shell wrapper
 ####      GOAL: Shell wrapper needs to sym link all files in store path to the out path in users home directory, then run the launcher with NO arguments.
-  acesx86_64 = writeShellApplication rec {
-  name = "acesx86_64";
-  text = ''
-    #!/bin/bash
-    export ACES64_DIR="\$HOME/.aces64"
-    STORE_PATH=\$(cat "\$HOME/.store_path.txt")
-
-    '';};
 
 
   sourceRoot = "./${pname}-${version}";
@@ -71,6 +63,48 @@ desktopItem = makeDesktopItem rec {
   desktopName = "War Thunder";
   categories = [ "Game" ];
 };
+  acesx86_64 = writeShellApplication rec {
+  name = "acesx86_64";
+  nativeBuildInputs = [ bash ];
+  text = ''
+    #!/bin/bash
+    export ACES64_DIR=$HOME/.aces64
+    export STORE_PATH=$PWD
+
+    echo "DEBUG::: STORE_PATH = $STORE_PATH"
+
+    echo "Check for home directory, create if not present."
+
+    if [ ! -d ""$ACES64_DIR" ]; then
+      echo "Directory not found."
+      mkdir -p "$ACES64_DIR"
+
+      echo "Directory created, linking contents from store."
+
+        for file in "$STORE_PATH"/*; do
+          if [ -f "$file" ]; then
+            filename=$(basename "$file")
+            ln -s "$file" "$ACES64_DIR/$file
+
+            echo "$file linked, DEBUG::: validating results."
+
+            if [ ! -e "$file" ]; then
+              echo "FATAL Error: Link creation for $file failure, breaking."
+              exit 1
+            else
+              echo "Linked $file is valid and exists, proceeding."
+          fi
+        done
+      else
+        echo "Directory already exists, no actions taken, proceeding."
+    fi
+
+    echo "DEBUG::: Changing root directory to $ACES64_DIR"
+
+    cd $ACES64_DIR || { echo "cd command rejected, breaking"; exit 1; }
+    ./launcher
+
+    '';};
 
 
 
