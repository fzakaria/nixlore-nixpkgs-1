From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badlion-client: 3.15.0 -> 4.3.0
Date: Wed, 29 May 2024 03:59:43 +0000
Message-ID: <315505.patch.e1f0444f49e6@nixpkgs.nixlore.dev>
In-Reply-To: <315505@nixpkgs.nixlore.dev>
References: <315505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315505/commits/e1f0444f49e6d38ab6c43a89bb3746b3ed146745
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use web.archive.org URL since it doesn’t look like there are any
stable URLs with binary downloads.
---
 pkgs/games/badlion-client/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
index 9900551d8cd6..a06f89d3d394 100644
--- a/pkgs/games/badlion-client/default.nix
+++ b/pkgs/games/badlion-client/default.nix
@@ -2,11 +2,13 @@
 
 let
   pname = "badlion-client";
-  version = "3.15.0";
+  version = "4.3.0";
 
   src = fetchurl {
-    url = "https://client-updates-cdn77.badlion.net/BadlionClient";
-    hash = "sha256-HqMgY9+Xnp4uSTWr//REZGv3p7ivwLX97vxGD5wqu9E=";
+    name = "badlion-client-linux";
+    # https://www.badlion.net/download/client/latest/linux
+    url = "https://web.archive.org/web/20240529090437if_/https://client-updates-cdn77.badlion.net/BadlionClient";
+    hash = "sha256-9elNLSqCO21m1T2D+WABKotD9FfW3FrcOxbnPdyVd+w=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
@@ -25,7 +27,8 @@ in
       description = "The Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
       homepage = "https://client.badlion.net";
       license = with licenses; [ unfree ];
-      maintainers = with maintainers; [];
-      platforms = platforms.linux;
+      maintainers = with maintainers; [ ];
+      mainProgram = "badlion-client";
+      platforms = [ "x86_64-linux" ];
     };
   }
