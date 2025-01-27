From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqglviewer: fix on darwin + add to qt6Packages
Date: Mon, 27 Jan 2025 15:09:20 +0000
Message-ID: <348549.rc1930687466@nixpkgs.nixlore.dev>
In-Reply-To: <348549.patch.280c2bf8b623@nixpkgs.nixlore.dev>
References: <348549@nixpkgs.nixlore.dev> <348549.patch.280c2bf8b623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348549#discussion_r1930687466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqglviewer/default.nix b/pkgs/development/libraries/libqglviewer/default.nix
> @@ -1,28 +1,38 @@
> [...]
>    src = fetchurl {
> -    url = "http://www.libqglviewer.com/src/libQGLViewer-${version}.tar.gz";
> +    url = "http://www.libqglviewer.com/src/libQGLViewer-${finalAttrs.version}.tar.gz";
>      sha256 = "sha256-J4+DKgstPvvg1pUhGd+8YFh5C3oPGHaQmDfLZzzkP/M=";
>    };
>  
> +  # Fix build on darwin, and install dylib instead of framework
> +  prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

```suggestion
  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
```
