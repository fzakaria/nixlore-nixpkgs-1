From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] s
Date: Sat, 11 Jan 2025 17:31:23 +0000
Message-ID: <372991.patch.096d92af63f3@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/096d92af63f35a7761b33ecceb2dd4baf6726c51
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index bc02fa743022..4c8fe6cfdf27 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -66,8 +66,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-vqpx85ZT1AzKk7dkZvMDMJf9GWalDM/F2JhaiMybMoY=";
   };
 
-#### TODO acesx86_64, re-write shell wrapper
-####      GOAL: Shell wrapper needs to sym link all files in store path to the out path in users home directory, then run the launcher with NO arguments.
+  desktopItem = [(makeDesktopItem {
+    name = "War-Thunder";
+    exec = "acesx86_64";
+    icon = "launcher";
+    desktopName = "War Thunder";
+    genericName = "War Thunder";
+    categories = [ "Game" ];
+    })];
+
+
 
 
   sourceRoot = "./${pname}-${version}";
@@ -145,14 +153,6 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
   '';
 
 
-  desktopItem = (makeDesktopItem {
-    name = "War-Thunder";
-    exec = "acesx86_64";
-    icon = "launcher";
-    desktopName = "War Thunder";
-    genericName = "War Thunder";
-    categories = [ "Game" ];
-    });
 
 
   meta = with lib; {
