From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: don't propagate unnecessary build inputs
Date: Mon, 04 Mar 2024 08:32:18 +0000
Message-ID: <292568.c1976001618@nixpkgs.nixlore.dev>
In-Reply-To: <292568@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568#issuecomment-1976001618
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully ran libtiff passthru tests on top of latest master branch with `imread` disabled (which [is broken](https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.imread.x86_64-linux/all) since 2024-01-14).

```diff
diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index d291be76627c..9e38322863cf 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       inherit libgeotiff imagemagick graphicsmagick gdal openimageio freeimage;
-      inherit (python3Packages) pillow imread;
+      inherit (python3Packages) pillow;
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
       };
```

```
nix-build -A libtiff.tests
/nix/store/lisq5y6r0vi0d8b8cbi08cy43dx7wbda-freeimage-unstable-2021-11-01
/nix/store/byijifay3w72j97f16crcymigwz51swb-gdal-3.8.4
/nix/store/iw8pj2lyb1almbnw9drf37rmrrlkqb5v-graphicsmagick-1.3.42
/nix/store/hy92fr0xbq19xs64vxdkrphv0ibhba22-imagemagick-7.1.1-29
/nix/store/v5a7ccwfmfkns7yp94ks5sx0r8l27ww4-libgeotiff-1.7.1
/nix/store/rn3d7lq7c4i1mm8qdccjlmrzdcqy4dcp-openimageio-2.5.5.0-bin
/nix/store/jwxzs2kwm8in88hmwf4kfq7rqwpjhsl5-python3.11-pillow-10.2.0
/nix/store/9i8zxxxmdq7bn95l1s3c5y1acb8gw37z-check-pkg-config-libtiff-4
```
