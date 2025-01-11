From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] trying new let in statement to solve the
Date: Sat, 11 Jan 2025 17:31:25 +0000
Message-ID: <372991.patch.8a928eded187@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/8a928eded187bbbb3430ffc0248affd8cb4738ed
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 8639effc94b0..8302e54eccda 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -66,17 +66,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-vqpx85ZT1AzKk7dkZvMDMJf9GWalDM/F2JhaiMybMoY=";
   };
 
-  desktopItem = (makeDesktopItem {
-    name = "War-Thunder";
-    exec = "acesx86_64";
-    icon = "launcher";
-    desktopName = "War Thunder";
-    genericName = "War Thunder";
-    categories = [ "Game" ];
-    });
-
-
-
 
   sourceRoot = "./${pname}-${version}";
   unpackPhase = false;
@@ -152,6 +141,20 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
   runHook postInstall
   '';
 
+  postInstallPhase = let
+
+  desktopItem = makeDesktopItem {
+    name = "War-Thunder";
+    exec = "acesx86_64";
+    icon = "launcher";
+    desktopName = "War Thunder";
+    genericName = "War Thunder";
+    categories = [ "Game" ];
+    }; in ''
+
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/${name}.desktop $out/share/${name}.desktop
+
 
 
 
