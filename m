From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Fri, 08 Nov 2024 14:50:57 +0000
Message-ID: <354311.rc1834527697@nixpkgs.nixlore.dev>
In-Reply-To: <354311.rc1834484020@nixpkgs.nixlore.dev>
References: <354311@nixpkgs.nixlore.dev> <354311.rc1834484020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1834527697
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    ln -s -T $out/lib/${libso} $out/lib/libfprint-2.so
> +    ln -s -T $out/lib/${libso} $out/lib/libfprint-2.so.2
> +
> +    # generate pkg-config file
> +    mkdir $out/lib/pkgconfig
> +    cat <<EOF >$out/lib/pkgconfig/libfprint-2.pc
> +    ${pcText}
> +    EOF

I was the one that added this,
does writeText work with `$out`? we need the final $out for this derivation, which is `placeholder "out"`.
when using writeText the `placeholder "out"`, i.e. the value of ${pout} will be the `out` of the writeText derivation.

Tried the following

Details
```diff
diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
index 7edb09662dd5..cbc30c55f9fe 100644
--- a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
+++ b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  writeText,
   fetchurl,
   rpm,
   cpio,
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
   '';
 
   pout = placeholder "out";
-  pcText = ''
+  pcText = writeText "libfprint-2.pc" ''
     prefix=${pout}
     includedir=${pout}/include
     libdir=${pout}/lib
@@ -71,9 +72,7 @@ stdenv.mkDerivation rec {
     ln -s -T $out/lib/${libso} $out/lib/libfprint-2.so.2
 
     mkdir $out/lib/pkgconfig
-    cat <<EOF >$out/lib/pkgconfig/libfprint-2.pc
-    ${pcText}
-    EOF
+    ln -s ${pcText} $out/lib/pkgconfig/libfprint-2.pc
 
     # get files from libfprint required to build the package
     cp -r ${libfprint}/lib/girepository-1.0 $out/lib
```
but this results in
```
prefix=/nix/store/74nys1q550zdk5lbms2xfgf0z3n1mc9d-libfprint-2.pc
includedir=/nix/store/74nys1q550zdk5lbms2xfgf0z3n1mc9d-libfprint-2.pc/include
libdir=/nix/store/74nys1q550zdk5lbms2xfgf0z3n1mc9d-libfprint-2.pc/lib

Name: libfprint-2
Description: Generic C API for fingerprint reader access
Version: 1.94.4
Requires: gio-unix-2.0 >= 2.56, gobject-2.0 >= 2.56
Libs: -L/nix/store/74nys1q550zdk5lbms2xfgf0z3n1mc9d-libfprint-2.pc/lib -lfprint-2
Cflags: -I/nix/store/74nys1q550zdk5lbms2xfgf0z3n1mc9d-libfprint-2.pc/include/libfprint-2
```
the correct one should be
```
prefix=/nix/store/l759c3vhkvn34r00bi25r71s3dw3y1y5-libfprint-focaltech-2808-a658-1.94.4
includedir=/nix/store/l759c3vhkvn34r00bi25r71s3dw3y1y5-libfprint-focaltech-2808-a658-1.94.4/include
libdir=/nix/store/l759c3vhkvn34r00bi25r71s3dw3y1y5-libfprint-focaltech-2808-a658-1.94.4/lib

Name: libfprint-2
Description: Generic C API for fingerprint reader access
Version: 1.94.4
Requires: gio-unix-2.0 >= 2.56, gobject-2.0 >= 2.56
Libs: -L/nix/store/l759c3vhkvn34r00bi25r71s3dw3y1y5-libfprint-focaltech-2808-a658-1.94.4/lib -lfprint-2
Cflags: -I/nix/store/l759c3vhkvn34r00bi25r71s3dw3y1y5-libfprint-focaltech-2808-a658-1.94.4/include/libfprint-2
```
that's why I did the cat <<EOF thing
