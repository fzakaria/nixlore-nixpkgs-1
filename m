From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal ([javac] error: Source option 7 is no longer supported. Use 8 or later)
Date: Mon, 11 Mar 2024 10:50:44 +0000
Message-ID: <294940.c1988153584@nixpkgs.nixlore.dev>
In-Reply-To: <294940@nixpkgs.nixlore.dev>
References: <294940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294940#issuecomment-1988153584
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting JDK to version 19 fixes the problem

```
diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 5d0fc7a65706..3b6300624029 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -38,7 +38,7 @@
 , libgeotiff
 , geos
 , giflib
-, jdk
+, jdk19
 , libheif
 , dav1d
 , libaom
@@ -77,6 +77,10 @@
 , zstd
 }:

+let
+  jdk = jdk19;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdal";
   version = "3.8.4";
```

but it would be great to get it working with supported JDK version.
