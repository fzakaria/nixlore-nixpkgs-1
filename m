From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixos/fonts.enableGhostscriptFonts: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:20 +0000
Message-ID: <335603.patch.7fece7e8ca26@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/7fece7e8ca26b5f5170d4b2c2ce91cd8205488f8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/ghostscript.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/fonts/ghostscript.nix b/nixos/modules/config/fonts/ghostscript.nix
index 5db7c0ac7179..dd28c72bba76 100644
--- a/nixos/modules/config/fonts/ghostscript.nix
+++ b/nixos/modules/config/fonts/ghostscript.nix
@@ -1,11 +1,8 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
   options = {
-    fonts.enableGhostscriptFonts = mkOption {
-      type = types.bool;
+    fonts.enableGhostscriptFonts = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to add the fonts provided by Ghostscript (such as
@@ -17,7 +14,7 @@ with lib;
 
   };
 
-  config = mkIf config.fonts.enableGhostscriptFonts {
+  config = lib.mkIf config.fonts.enableGhostscriptFonts {
     fonts.packages = [ pkgs.ghostscript.fonts ];
   };
 }
