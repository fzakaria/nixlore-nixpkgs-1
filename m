From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.4.1 -> 2.4.2
Date: Sat, 07 Dec 2024 16:34:48 +0000
Message-ID: <360507.c2525238489@nixpkgs.nixlore.dev>
In-Reply-To: <360507@nixpkgs.nixlore.dev>
References: <360507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360507#issuecomment-2525238489
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm that the problem is in `libdjinterop` version.
> 
> ```
> CMake Warning at CMakeLists.txt:2266 (find_package):
>   Could not find a configuration file for package "DjInterop" that exactly
>   matches requested version "0.22.1".
> 
>   The following configuration files were considered but not accepted:
> 
>     /nix/store/pb36pxwg9g84g5vrdl5dpjzxnbzqa0gh-libdjinterop-dev/lib/cmake/DjInterop/DjInteropConfig.cmake, version: 0.20.2
> ```
> 
> Currently trying to build mixxx with the following:
> 
> ```nix
>   home.packages = with pkgs;
>     let
>       libdjinteropLatest = libdjinterop.overrideAttrs {
>         src = fetchFromGitHub {
>           owner = "xsco";
>           repo = "libdjinterop";
>           rev = "0.22.1";
>           hash = "sha256-x0GbuUDmx8ooiaD/8J5VvIG239d5uDdK5H1tnwHd62c=";
>         };
>       };
>       mixxxLocal = mixxx.override { libdjinterop = libdjinteropLatest; };
>     in [ ... ];
> ```
> 
> EDIT: mixxx built without errors, and running it seems to work.

Fixed by #362866
