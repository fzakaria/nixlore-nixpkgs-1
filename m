From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] s
Date: Sat, 11 Jan 2025 17:31:17 +0000
Message-ID: <372991.patch.ba2e3a64373b@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/ba2e3a64373b100b60395433b9f759a7b03b8dea
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 6447dfe1c5af..eba44e355841 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -123,19 +123,22 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     install -m755 -D launcher.ico $out/share/pixmaps/launcher.png
     echo "DEBUG::: Installing the fucking desktop file"
     mkdir -p "$out/share/applications"
-    if [ ! -f $out/share/applications/War-Thunder.desktop ]; then
-      echo "FATAL ERROR: DEBUG::: Fucking desktop file wasnt copied right again, breaking"
-      exit 1
-    else
-      echo "INFO: desktop file installed."
-    fi
+#    cp -rf "${desktopItem}/share/applications/War-Thunder.desktop" "$out/share/applications"
+#    if [ ! -f $out/share/applications/War-Thunder.desktop ]; then
+#      echo "FATAL ERROR: DEBUG::: Fucking desktop file wasnt copied right again, breaking"
+#      exit 1
+#    else
+#      echo "INFO: desktop file installed."
+#    fi
+    echo "INFO: Skpipping cp -rf desktopItem"
     echo "INFO: sym linking aces to WarThunder for purposes of desktop execution."
     ln -s ${acesx86_64}/bin/acesx86_64 $out/bin/WarThunder
 
-
+    echo "INFO: Installing bins to out/bin"
     install -m755 -D launcher $out/bin
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
+    echo "INFO: Done."
 
   runHook postInstall
   '';
