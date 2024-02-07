From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Wed, 07 Feb 2024 15:42:18 +0000
Message-ID: <286284.rc1481684026@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1479756063@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1479756063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1481684026
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20309,6 +20309,8 @@ with pkgs;
>  
>    xcpretty = callPackage ../development/tools/xcpretty { };
>  
> +  xcbeautify = callPackage ../by-name/xc/xcbeautify/package.nix { stdenv = gcc13Stdenv; };
> +


> This package is similar to `xcpreety` and hence I at first placed it there

`xcpreety` was added before `pkgs/by-name/` existed. Recently we have [decided](https://github.com/NixOS/nixpkgs/pull/275539) that all new packages that can go under `pkgs/by-name/` must go there, and must **not** be declared in `pkgs/top-level/all-packages.nix`. 

In the future `xcpreety` too will be moved to `pkgs/by-name/xc/xcpreety/package.nix`.

> Some clarity on next steps would be great :)

The package definition is already in the correct place: `pkgs/by-name/xc/xcbeautify/package.nix`

You just need to remove the line `xcbeautify = callPackage ../by-name/xc/xcbeautify/package.nix { stdenv = gcc13Stdenv; };` from `pkgs/top-level/all-packages.nix`.

After that, you can check that the package still builds correctly.

More info at [by-name/README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)
