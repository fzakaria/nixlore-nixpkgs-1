From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grass: fix build by using libxml2 with http support
Date: Tue, 30 Jul 2024 16:37:59 +0000
Message-ID: <331118.patch.309eb346d6d2@nixpkgs.nixlore.dev>
In-Reply-To: <331118@nixpkgs.nixlore.dev>
References: <331118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331118/commits/309eb346d6d2141c6395cdaf33de1a69489fa90c
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/grass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 41d560a4ebd5..f221b8e4e8c4 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libmysqlclient
     libpng
     libtiff
-    libxml2
+    (libxml2.override { enableHttp = true; })
     netcdf
     pdal
     postgresql
