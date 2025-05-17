From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] jo: avoid with lib;
Date: Sat, 17 May 2025 17:52:06 +0000
Message-ID: <408071.patch.ec6956aa05b3@nixpkgs.nixlore.dev>
In-Reply-To: <408071@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071/commits/ec6956aa05b3ea1f6a919815babdb1907322bd62
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jo/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/jo/package.nix b/pkgs/by-name/jo/jo/package.nix
index 1c9bb4365a9e..19e0aa754199 100644
--- a/pkgs/by-name/jo/jo/package.nix
+++ b/pkgs/by-name/jo/jo/package.nix
@@ -26,12 +26,14 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Small utility to create JSON objects";
     homepage = "https://github.com/jpmens/jo";
     mainProgram = "jo";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.markus1189 ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      markus1189
+    ];
+    platforms = lib.platforms.all;
   };
 }
