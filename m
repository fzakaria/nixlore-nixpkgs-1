From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qgis: don't build with grass by default
Date: Mon, 15 Jan 2024 17:47:25 +0000
Message-ID: <281189.patch.57d54f9dfa69@nixpkgs.nixlore.dev>
In-Reply-To: <281189@nixpkgs.nixlore.dev>
References: <281189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281189/commits/57d54f9dfa69ce11afc3c41cb55c12ce1c0bfaa4
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 5322b1fb3441..12915d631132 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -6,7 +6,7 @@
 , wrapGAppsHook
 , wrapQtAppsHook
 
-, withGrass ? true
+, withGrass ? false
 , withWebKit ? false
 
 , bison
@@ -156,6 +156,7 @@ in mkDerivation rec {
     "-DWITH_3D=True"
     "-DWITH_PDAL=True"
     "-DENABLE_TESTS=False"
+    (lib.cmakeBool "WITH_GRASS" withGrass)
   ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
     ++ lib.optional withGrass (let
         gmajor = lib.versions.major grass.version;
