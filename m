From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: fix `updateScript` definition
Date: Mon, 25 Nov 2024 14:53:31 +0000
Message-ID: <359021.patch.d4bf0c4a1304@nixpkgs.nixlore.dev>
In-Reply-To: <359021@nixpkgs.nixlore.dev>
References: <359021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359021/commits/d4bf0c4a1304e7ad7709deafa4de3c780822fa15
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script does not take `username` and `token` parameters anymore,
since 44754ac517ceecf2a8b95318c45e28192e813a8b (thanks Luke!)

As a side-effect, R. RyanTM should now keep `factorio` up-to-date
like the good bot it is.  <3

(cherry picked from commit afa66f475581570610d399839623f125f7e5bad8)
---
 pkgs/by-name/fa/factorio/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index ebeb71d4e245..82952186d86e 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -201,15 +201,7 @@ let
         $out/bin/factorio
     '';
 
-    passthru.updateScript =
-      if (username != "" && token != "") then
-        [
-          ./update.py
-          "--username=${username}"
-          "--token=${token}"
-        ]
-      else
-        null;
+    passthru.updateScript = ./update.py;
 
     meta = {
       description = "Game in which you build and maintain factories";
