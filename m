From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.exifr: set tool paths
Date: Sat, 30 Mar 2024 22:21:53 +0000
Message-ID: <300101.rc1545504696@nixpkgs.nixlore.dev>
In-Reply-To: <300101.patch.9b794cf97361@nixpkgs.nixlore.dev>
References: <300101@nixpkgs.nixlore.dev> <300101.patch.9b794cf97361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300101#discussion_r1545504696
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1056,6 +1056,28 @@ let
> [...]
> +        substituteInPlace R/load_hook.R \
> +          --replace-fail \
> +          ".onAttach <- function(libname, pkgname) {"\
> +          ".onAttach <- function(libname, pkgname) {
> +               options(
> +                   exifr.perlpath = \"${lib.getBin pkgs.perl}/bin/perl\",
> +                   exifr.exiftoolcommand = \"${lib.getBin pkgs.exiftool}/bin/exiftool\"
> +               )"

```suggestion
        for f in .onLoad .onAttach ; do
          substituteInPlace R/load_hook.R \
            --replace-fail \
            "$f <- function(libname, pkgname) {" \
            "$f <- function(libname, pkgname) {
                 options(
                     exifr.perlpath = \"${lib.getBin pkgs.perl}/bin/perl\",
                     exifr.exiftoolcommand = \"${lib.getBin pkgs.exiftool}/bin/exiftool\"
                 )"
        done
```
