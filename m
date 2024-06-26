From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lgogdownloader: remove `meta = with lib;`
Date: Wed, 26 Jun 2024 16:50:20 +0000
Message-ID: <322684.patch.67c56278a728@nixpkgs.nixlore.dev>
In-Reply-To: <322684@nixpkgs.nixlore.dev>
References: <322684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322684/commits/67c56278a72833e7c1425f8c5d089a90158e13e9
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/games/lgogdownloader/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/lgogdownloader/default.nix b/pkgs/games/lgogdownloader/default.nix
index f36ccd4df8b2..6a543ec30cbe 100644
--- a/pkgs/games/lgogdownloader/default.nix
+++ b/pkgs/games/lgogdownloader/default.nix
@@ -61,12 +61,12 @@ stdenv.mkDerivation rec {
     version = testers.testVersion { package = lgogdownloader; };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Unofficial downloader to GOG.com for Linux users. It uses the same API as the official GOGDownloader";
     mainProgram = "lgogdownloader";
     homepage = "https://github.com/Sude-/lgogdownloader";
-    license = licenses.wtfpl;
-    maintainers = with maintainers; [ _0x4A6F ];
-    platforms = platforms.linux;
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ _0x4A6F ];
+    platforms = lib.platforms.linux;
   };
 }
