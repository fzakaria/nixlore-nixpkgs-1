From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgis-ltr: don't build with grass by default
Date: Mon, 15 Jan 2024 17:47:26 +0000
Message-ID: <281189.patch.5fe419864fa7@nixpkgs.nixlore.dev>
In-Reply-To: <281189@nixpkgs.nixlore.dev>
References: <281189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281189/commits/5fe419864fa7354703c56b08a7c90993a91b6d31
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index 7a19b6b94b4a..20bdc69852e1 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -7,7 +7,7 @@
 , substituteAll
 , wrapGAppsHook
 
-, withGrass ? true
+, withGrass ? false
 , withWebKit ? false
 
 , bison
@@ -155,6 +155,7 @@ in mkDerivation rec {
     "-DWITH_3D=True"
     "-DWITH_PDAL=TRUE"
     "-DENABLE_TESTS=False"
+    (lib.cmakeBool "WITH_GRASS" withGrass)
   ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
     ++ lib.optional withGrass (let
         gmajor = lib.versions.major grass.version;
