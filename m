From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ppp: remove 'with lib' usage
Date: Fri, 20 Dec 2024 21:55:27 +0000
Message-ID: <366940.patch.6a03ad39361b@nixpkgs.nixlore.dev>
In-Reply-To: <366940@nixpkgs.nixlore.dev>
References: <366940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366940/commits/6a03ad39361bb7c2ca9cf90ecb17d40113efda67
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index 703498f162fa..83ccf65a19b1 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -73,16 +73,16 @@ stdenv.mkDerivation rec {
     inherit (nixosTests) pppd;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://ppp.samba.org";
     description = "Point-to-point implementation to provide Internet connections over serial lines";
-    license = with licenses; [
+    license = with lib.licenses; [
       bsdOriginal
       publicDomain
       gpl2Only
       lgpl2
     ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ stv0g ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ stv0g ];
   };
 }
