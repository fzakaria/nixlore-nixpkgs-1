From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] triforce-lv2: remove `with lib;` usage
Date: Wed, 25 Jun 2025 00:22:48 +0000
Message-ID: <419729.patch.737f0b98d7d3@nixpkgs.nixlore.dev>
In-Reply-To: <419729@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729/commits/737f0b98d7d3a1e343a4c2e85c541c471f7ce5d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triforce-lv2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index 71df43f9b6dd..0d736c449692 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "LIBDIR=lib"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/chadmed/triforce";
     description = "Beamformer for Apple Silicon laptops";
     longDescription = ''
@@ -45,11 +45,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       - MacBook Pro 16" (M1 Pro/Max, M2 Pro/Max)
       - MacBook Air 15" (M2)
     '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       normalcea
       yuka
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })
