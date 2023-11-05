From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: switch to texlive.withPackages
Date: Sun, 05 Nov 2023 12:43:40 +0000
Message-ID: <265514.rc1382568834@nixpkgs.nixlore.dev>
In-Reply-To: <265514.patch.25708f8e5a38@nixpkgs.nixlore.dev>
References: <265514@nixpkgs.nixlore.dev> <265514.patch.25708f8e5a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265514#discussion_r1382568834
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      ghostscriptX imagemagick fftw
>      boehmgc ncurses readline gsl libsigsegv
>      zlib perl curl qtbase qtsvg boost
> -    texLive
> +    (texliveSmall.withPackages (ps: with ps; [ epsf cm-super texinfo media9 ocgx2 collection-latexextra ]))

```suggestion
    (texliveSmall.withPackages (ps: with ps; [ epsf cm-super ps.texinfo media9 ocgx2 collection-latexextra ]))
```
Force push in a moment.
