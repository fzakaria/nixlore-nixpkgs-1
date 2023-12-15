From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox: switch to wineWowPackages.stable
Date: Fri, 15 Dec 2023 18:35:27 +0000
Message-ID: <274516.patch.e4129a6cad6e@nixpkgs.nixlore.dev>
In-Reply-To: <274516@nixpkgs.nixlore.dev>
References: <274516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274516/commits/e4129a6cad6e0e599e4c81522f513d2c06d195b5
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a9bf124 (PR #273232) winePackages.staging was upgraded from 8.20 to
9.0-rc1 after which WinBox refuses to run

This change downgrades wine to the stable release (8.20)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff762e7deb25..ff9ffbc5923c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2145,7 +2145,7 @@ with pkgs;
   vrrtest = callPackage ../tools/video/vrrtest { };
 
   winbox = callPackage ../tools/admin/winbox {
-    wine = wineWowPackages.staging;
+    wine = wineWowPackages.stable;
   };
 
   wtwitch = callPackage ../tools/video/wtwitch { };
