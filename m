From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] s
Date: Sat, 11 Jan 2025 17:30:53 +0000
Message-ID: <372991.patch.791f9f7b5384@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/791f9f7b5384ed3341006122791b062205653f6b
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index d7540640cf98..11e9fecd8552 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,7 +7,7 @@ let
 
   text = ''
     #!/bin/bash
-    export "STORE_PATH"="$(dirname "$(readlink -f "$(which WarThunder)")")"
+    export "STORE_PATH"="$(dirname "$(readlink -f "$(which launcher)")")"
     echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
     echo "Check for home directory, create if not present."
@@ -124,9 +124,13 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     fi
     echo "INFO: sym linking aces to WarThunder for purposes of desktop execution."
     ln -s ${acesx86_64}/bin/acesx86_64 $out/bin/WarThunder
+    touch store_path
+    cp store_path $out/bin/store_path
+    cp store_path $out/${pname}-${version}/store_path
+    ln -sf $out/bin/store_path $out/${pname}-${version}/store_path
     install -m755 -D launcher "$out/bin/launcher"
-    install -m755 -D gaijin_selfupdater $out/bin
-    install -m755 -D bpreport $out/bin
+    install -m755 -D gaijin_selfupdater "$out/bin"
+    install -m755 -D bpreport "$out/bin"
 
   runHook postInstall
   '';
