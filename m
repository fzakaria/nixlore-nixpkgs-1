From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] s
Date: Sat, 11 Jan 2025 17:31:29 +0000
Message-ID: <372991.patch.d013780fb366@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/d013780fb366ce2cc867d0166769bc8e8cf60634
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index e23c2ff7bcb8..20d27425b663 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -83,7 +83,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
   installPhase = let
 
   desktopItem = makeDesktopItem {
-    name = "War-Thunder";
+    name = "WarThunder";
     exec = "acesx86_64";
     icon = "launcher";
     desktopName = "War Thunder";
@@ -139,7 +139,9 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
     echo "INFO: Done, installing desktop entry."
-    install -m755 -D ${desktopItem}/share/applications/${name}.desktop $out/share/${name}.desktop
+
+    install -m755 -D ${desktopItem}/share/applications/${name}.desktop $out/share/applications
+
     echo "INFO: Done"
 
   runHook postInstall
