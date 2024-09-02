From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblas: add geospatial team as maintainer
Date: Mon, 02 Sep 2024 14:02:40 +0000
Message-ID: <339017.patch.f5dc7311a4ee@nixpkgs.nixlore.dev>
In-Reply-To: <339017@nixpkgs.nixlore.dev>
References: <339017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339017/commits/f5dc7311a4ee94a40d6ae71e195f0bfe46efc261
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libLAS/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libLAS/default.nix b/pkgs/development/libraries/libLAS/default.nix
index 4b00de811573..b92d9161c1a3 100644
--- a/pkgs/development/libraries/libLAS/default.nix
+++ b/pkgs/development/libraries/libLAS/default.nix
@@ -49,11 +49,11 @@ stdenv.mkDerivation rec {
     install_name_tool -change "@rpath/liblas.3.dylib" "$out/lib/liblas.3.dylib" $out/lib/liblas_c.dylib
   '';
 
-  meta = {
+  meta = with lib; {
     description = "LAS 1.0/1.1/1.2 ASPRS LiDAR data translation toolset";
     homepage = "https://liblas.org";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.michelk ];
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; teams.geospatial.members ++ [ lib.maintainers.michelk ];
   };
 }
