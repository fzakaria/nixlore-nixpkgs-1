From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgis: add withSfcgal option
Date: Thu, 19 Dec 2024 22:42:09 +0000
Message-ID: <366650.patch.007496f756d0@nixpkgs.nixlore.dev>
In-Reply-To: <366650@nixpkgs.nixlore.dev>
References: <366650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366650/commits/007496f756d0e604fdb72d7035ce86ebbfd04112
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/postgis.nix | 44 ++++++++++++++++-----
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 1611fe05600e..133e25553d50 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -26,6 +26,8 @@
   automake,
   libtool,
   which,
+  sfcgal,
+  withSfcgal ? false,
 }:
 
 let
@@ -47,15 +49,18 @@ buildPostgresqlExtension (finalAttrs: {
     hash = "sha256-wh7Lav2vnKzGWuSvvMFvAaGV7ynD+KgPsFUgujdtzlA=";
   };
 
-  buildInputs = [
-    libxml2
-    geos
-    proj
-    gdal
-    json_c
-    protobufc
-    pcre2.dev
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
+  buildInputs =
+    [
+      libxml2
+      geos
+      proj
+      gdal
+      json_c
+      protobufc
+      pcre2.dev
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin libiconv
+    ++ lib.optional withSfcgal sfcgal;
   nativeBuildInputs = [
     autoconf
     automake
@@ -87,7 +92,7 @@ buildPostgresqlExtension (finalAttrs: {
     "--with-gdalconfig=${gdal}/bin/gdal-config"
     "--with-jsondir=${json_c.dev}"
     "--disable-extension-upgrades-install"
-  ];
+  ] ++ lib.optional withSfcgal "--with-sfcgal=${sfcgal}/bin/sfcgal-config";
 
   makeFlags = [
     "PERL=${perl}/bin/perl"
@@ -130,6 +135,25 @@ buildPostgresqlExtension (finalAttrs: {
         end$$;
         -- st_makepoint goes through c code
         select st_makepoint(1, 1);
+      ''
+      + lib.optionalString withSfcgal ''
+        CREATE EXTENSION postgis_sfcgal;
+        do $$
+        begin
+          if postgis_sfcgal_version() <> '${sfcgal.version}' then
+            raise '"%" does not match "${sfcgal.version}"', postgis_sfcgal_version();
+          end if;
+        end$$;
+        CREATE TABLE geometries (
+          name varchar,
+          geom geometry(PolygonZ) NOT NULL
+        );
+
+        INSERT INTO geometries(name, geom) VALUES
+          ('planar geom', 'PolygonZ((1 1 0, 1 2 0, 2 2 0, 2 1 0, 1 1 0))'),
+          ('nonplanar geom', 'PolygonZ((1 1 1, 1 2 -1, 2 2 2, 2 1 0, 1 1 1))');
+
+        SELECT name from geometries where cg_isplanar(geom);
       '';
   };
 
