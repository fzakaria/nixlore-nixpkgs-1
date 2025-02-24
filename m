From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maim: use std=c++17 to build
Date: Mon, 24 Feb 2025 09:15:18 +0000
Message-ID: <384652.rc1967254921@nixpkgs.nixlore.dev>
In-Reply-To: <384652.patch.69379f609c35@nixpkgs.nixlore.dev>
References: <384652@nixpkgs.nixlore.dev> <384652.patch.69379f609c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384652#discussion_r1967254921
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
> @@ -52,6 +52,10 @@ stdenv.mkDerivation rec {
>      icu
>    ];
>  
> +  buildPhase = ''
> +    NIX_CFLAGS_COMPILE="-std=c++17 $NIX_CFLAGS_COMPILE"
> +  '';
> +

Don't have an opinion whether adding `-std=c++17` to `NIX_CFLAGS_COMPILE` is the best solution or not, but this could probably just be changed to this:
```suggestion
  env.NIX_CFLAGS_COMPILE = "-std=c++17";
```
(haven't tested)
