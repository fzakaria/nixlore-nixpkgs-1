From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cameradar: unbreak
Date: Fri, 29 Nov 2024 18:59:37 +0000
Message-ID: <360196.patch.d9931a5695d3@nixpkgs.nixlore.dev>
In-Reply-To: <360196@nixpkgs.nixlore.dev>
References: <360196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360196/commits/d9931a5695d3a570b5fdf4279735fe13fb101baf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ca/cameradar/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ca/cameradar/package.nix b/pkgs/by-name/ca/cameradar/package.nix
index 1a7b2dc647a5..8232308bd6a8 100644
--- a/pkgs/by-name/ca/cameradar/package.nix
+++ b/pkgs/by-name/ca/cameradar/package.nix
@@ -30,8 +30,6 @@ buildGoModule rec {
   subPackages = [
     "cmd/cameradar"
   ];
-  # At least one test is outdated
-  #doCheck = false;
 
   meta = {
     description = "RTSP stream access tool";
@@ -39,9 +37,5 @@ buildGoModule rec {
     changelog = "https://github.com/Ullaakut/cameradar/releases/tag/v${version}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ fab ];
-    # Upstream issue, doesn't build with latest curl, see
-    # https://github.com/Ullaakut/cameradar/issues/320
-    # https://github.com/andelf/go-curl/issues/84
-    broken = true;
   };
 }
