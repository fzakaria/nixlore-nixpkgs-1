From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/appimage: minor fix eval
Date: Sun, 21 Jul 2024 23:48:18 +0000
Message-ID: <329018.patch.71b3f89bee13@nixpkgs.nixlore.dev>
In-Reply-To: <329018@nixpkgs.nixlore.dev>
References: <329018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329018/commits/71b3f89bee13a14ea4c2c6522ae22346f863d0f4
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/appimage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/appimage.nix b/nixos/modules/programs/appimage.nix
index f5c16b349f6f..c0379557c97a 100644
--- a/nixos/modules/programs/appimage.nix
+++ b/nixos/modules/programs/appimage.nix
@@ -23,7 +23,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    boot.binfmt.registrations.appimage = lib.mkIf cfg.binfmt (
+    boot.binfmt.registrations = lib.mkIf cfg.binfmt (
       let
         appimage_common = {
           wrapInterpreterInShell = false;
