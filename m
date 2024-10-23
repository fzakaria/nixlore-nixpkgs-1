From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 07:17:05 +0000
Message-ID: <350654.rc1812034066@nixpkgs.nixlore.dev>
In-Reply-To: <350654.rc1812024559@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev> <350654.rc1812024559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1812034066
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -22,26 +26,46 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-//ayB5ayYM5FqiSXDDns2tIL+PJ0Osvkp8+MEEL0L+8=";
>    };
>  
> -  cargoLock = {
> +  postPatch = ''
> +    sed -i -f ${./ruff_exe.sed} python/ruff/__main__.py
> +    sed -i 's#@RUFF_BIN@#${placeholder "bin"}/bin/ruff#' python/ruff/__main__.py

The content I'm removing is larger than I'm confident with a patch. That inflates the size of the patch and makes it brittle.

That removes this:
https://github.com/astral-sh/ruff/blob/2f88f849726d50de91efc48ac0148395b7231cd0/python/ruff/__main__.py#L9-L57
