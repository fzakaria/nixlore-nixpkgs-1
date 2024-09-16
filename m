From: "rcmlz" <19784049+rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireworld: fix desktopItems exec
Date: Mon, 16 Sep 2024 16:10:53 +0000
Message-ID: <342340.patch.7a132bf1c799@nixpkgs.nixlore.dev>
In-Reply-To: <342340@nixpkgs.nixlore.dev>
References: <342340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342340/commits/7a132bf1c799e5e25cb7c3969d61ce5830daeba8
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktopItem is not working, because the binary is "bin/Wireworld" (Capital W) but in the "share/applications/Wireworld.desktop" it is linked to "wireworld" (small W)
---
 pkgs/games/wireworld/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/wireworld/default.nix b/pkgs/games/wireworld/default.nix
index 2b23144c00b5..00c69cf7d7a9 100644
--- a/pkgs/games/wireworld/default.nix
+++ b/pkgs/games/wireworld/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       name = "Wireworld";
-      exec = pname;
+      exec = "Wireworld";
       comment = "";
       desktopName = "Wireworld";
       genericName = "Wireworld";
