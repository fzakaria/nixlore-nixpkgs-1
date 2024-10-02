From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tclPackages: init
Date: Wed, 02 Oct 2024 14:35:37 +0000
Message-ID: <344716.rc1784649523@nixpkgs.nixlore.dev>
In-Reply-To: <344716.patch.e219b3dc566d@nixpkgs.nixlore.dev>
References: <344716@nixpkgs.nixlore.dev> <344716.patch.e219b3dc566d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344716#discussion_r1784649523
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9515,7 +9515,7 @@ with pkgs;
>  
>    nanoemoji = python3Packages.callPackage ../tools/misc/nanoemoji { };
>  
> -  nagelfar = callPackage ../development/tools/nagelfar { };
> +  nagelfar = tclPackages.callPackage ../development/tools/nagelfar { };

There are two ways to migrate top-level packages that use tcl packages. This is the first. The second is to keep the regular `callPackage` and get the tcl dependency from the `tclPackages` set, like this:

```diff
--- a/pkgs/applications/version-management/fossil/default.nix
+++ b/pkgs/applications/version-management/fossil/default.nix
@@ -12,7 +12,7 @@
 , sqlite
 , ed
 , which
-, tcllib
+, tclPackages
 , withJson ? true
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   # required for build time tool `./tools/translate.c`
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  nativeBuildInputs = [ installShellFiles tcl tcllib ];
+  nativeBuildInputs = [ installShellFiles tcl tclPackages.tcllib ];
 
   buildInputs = [ zlib openssl readline which ed ]
     ++ lib.optional stdenv.isDarwin libiconv
```

Using `tclPackages.callPackage` in `all-packages.nix` is incompatible with `by-name`, so I'll go with the other option. Other maintainers seem to agree https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1483153767
