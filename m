From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bankstown-lv2: remove `with lib;` usage
Date: Tue, 24 Jun 2025 00:51:57 +0000
Message-ID: <419417.patch.240fa04e1e8f@nixpkgs.nixlore.dev>
In-Reply-To: <419417@nixpkgs.nixlore.dev>
References: <419417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419417/commits/240fa04e1e8f009f22867d05620bdb6971ae46f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bankstown-lv2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bankstown-lv2/package.nix b/pkgs/by-name/ba/bankstown-lv2/package.nix
index 6147ed1e0f05..50b8ac2c8f43 100644
--- a/pkgs/by-name/ba/bankstown-lv2/package.nix
+++ b/pkgs/by-name/ba/bankstown-lv2/package.nix
@@ -31,14 +31,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "LIBDIR=lib"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/chadmed/bankstown";
     description = "Lightweight psychoacoustic bass enhancement plugin";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       normalcea
       yuka
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })
