From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mapcache on darwin
Date: Fri, 25 Apr 2025 02:19:31 +0000
Message-ID: <401474.c2829229209@nixpkgs.nixlore.dev>
In-Reply-To: <401474@nixpkgs.nixlore.dev>
References: <401474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401474#issuecomment-2829229209
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build mapcache on aarch64-darwin with the following patch, but I have no idea why tiff is failing.

```patch
diff --git a/pkgs/by-name/ma/mapcache/package.nix b/pkgs/by-name/ma/mapcache/package.nix
index 5d38ce3f0362..b421b98cb501 100644
--- a/pkgs/by-name/ma/mapcache/package.nix
+++ b/pkgs/by-name/ma/mapcache/package.nix
@@ -12,6 +12,7 @@
   fcgi,
   gdal,
   geos,
+  gfortran,
   libgeotiff,
   libjpeg,
   libpng,
@@ -34,10 +35,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-AwdZdOEq9SZ5VzuBllg4U1gdVxZ9IVdqiDrn3QuRdCk=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # work around for `ld: file not found: @rpath/libquadmath.0.dylib`
+      gfortran.cc
+    ];
 
   buildInputs = [
     apacheHttpd
@@ -62,7 +68,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     (lib.cmakeBool "WITH_BERKELEY_DB" true)
     (lib.cmakeBool "WITH_MEMCACHE" true)
-    (lib.cmakeBool "WITH_TIFF" true)
+    (lib.cmakeBool "WITH_TIFF" false)
     (lib.cmakeBool "WITH_GEOTIFF" true)
     (lib.cmakeBool "WITH_PCRE2" true)
     (lib.cmakeFeature "APACHE_MODULE_DIR" "${placeholder "out"}/modules")
```
