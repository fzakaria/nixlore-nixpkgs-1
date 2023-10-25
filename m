From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cardboard: use `mkPackageOptionMD`
Date: Wed, 25 Oct 2023 16:46:40 +0000
Message-ID: <263376.patch.4aca47a369be@nixpkgs.nixlore.dev>
In-Reply-To: <263376@nixpkgs.nixlore.dev>
References: <263376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263376/commits/4aca47a369be85bebeb07bef552b648d9284a75e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/cardboard.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/programs/wayland/cardboard.nix b/nixos/modules/programs/wayland/cardboard.nix
index 420efc69ebea..262c698c74ba 100644
--- a/nixos/modules/programs/wayland/cardboard.nix
+++ b/nixos/modules/programs/wayland/cardboard.nix
@@ -9,14 +9,7 @@ in
   options.programs.cardboard = {
     enable = lib.mkEnableOption (lib.mdDoc "cardboard");
 
-    package = lib.mkOption {
-      type = with lib.types; nullOr package;
-      default = pkgs.cardboard;
-      defaultText = lib.literalExpression "pkgs.cardboard";
-      description = lib.mdDoc ''
-        cardboard package to use.
-      '';
-    };
+    package = lib.mkPackageOptionMD pkgs "cardboard" { };
   };
 
   config = lib.mkIf cfg.enable (lib.mkMerge [
