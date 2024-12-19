From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {yoda,lhapdf,fastnlo-toolkit}: fix and enable strictDeps
Date: Thu, 19 Dec 2024 22:12:25 +0000
Message-ID: <366449.rc1893204342@nixpkgs.nixlore.dev>
In-Reply-To: <366449.rc1893168542@nixpkgs.nixlore.dev>
References: <366449@nixpkgs.nixlore.dev> <366449.rc1893168542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366449#discussion_r1893204342
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
> @@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
>      ./yoda2_support.patch
>    ];
>  
> +  nativeBuildInputs = [
> +    lhapdf # lhapdf-config
> +    yoda # yoda-config

Maybe there was a silent regression at some point. However, I'm almost sure the extension is not useful. The following change worked for me:
```diff
diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
index d43cc2698c1b..6349072ac70f 100644
--- a/pkgs/by-name/fa/fastnlo-toolkit/package.nix
+++ b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   boost,
-  gfortran,
   lhapdf,
   ncurses,
   perl,
@@ -38,8 +37,6 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       boost
-      gfortran
-      gfortran.cc.lib
       lhapdf
       yoda
     ]
```
