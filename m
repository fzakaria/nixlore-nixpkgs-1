From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spatialite_tools: adopt package under geospatial team
Date: Thu, 06 Feb 2025 14:19:15 +0000
Message-ID: <379845.patch.d2636f997830@nixpkgs.nixlore.dev>
In-Reply-To: <379845@nixpkgs.nixlore.dev>
References: <379845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379845/commits/d2636f9978302a5aaa8b7adcc8bb45257b649f32
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spatialite_tools/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spatialite_tools/package.nix b/pkgs/by-name/sp/spatialite_tools/package.nix
index 03deae8f639c..958c5f845ac5 100644
--- a/pkgs/by-name/sp/spatialite_tools/package.nix
+++ b/pkgs/by-name/sp/spatialite_tools/package.nix
@@ -58,16 +58,16 @@ stdenv.mkDerivation rec {
     version = "${libspatialite.version}";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Complete sqlite3-compatible CLI front-end for libspatialite";
     homepage = "https://www.gaia-gis.it/fossil/spatialite-tools";
-    license = with licenses; [
+    license = with lib.licenses; [
       mpl11
       gpl2Plus
       lgpl21Plus
     ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dotlambda ];
+    platforms = lib.platforms.unix;
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ dotlambda ]);
     mainProgram = "spatialite_tool";
   };
 }
