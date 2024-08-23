From: "Dovydas Kersys" <dovydas@kersys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apple-cursor: modify license
Date: Fri, 23 Aug 2024 22:14:55 +0000
Message-ID: <336881.patch.3043a60eabef@nixpkgs.nixlore.dev>
In-Reply-To: <336881@nixpkgs.nixlore.dev>
References: <336881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336881/commits/3043a60eabefcaee1a587c240d718d49ebb38156
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/apple-cursor/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/icons/apple-cursor/default.nix b/pkgs/data/icons/apple-cursor/default.nix
index 81643854fc42..6f33219ed6c5 100644
--- a/pkgs/data/icons/apple-cursor/default.nix
+++ b/pkgs/data/icons/apple-cursor/default.nix
@@ -29,7 +29,12 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Opensource macOS Cursors";
     homepage = "https://github.com/ful1e5/apple_cursor";
-    license = licenses.gpl3;
+    license = [
+      licenses.gpl3Only
+    
+      # Potentially a derivative work of copyrighted Apple designs
+      licenses.unfree
+    ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ colemickens dxwil ];
   };
