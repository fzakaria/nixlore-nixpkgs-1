From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 07:28:02 +0000
Message-ID: <350654.rc1812054448@nixpkgs.nixlore.dev>
In-Reply-To: <350654.rc1812024559@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev> <350654.rc1812024559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1812054448
X-GitHub-Login: GaetanLepage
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

Wouldn't the following be enough ?
```nix
substituteInPlace python/ruff/__main__.py \
  --replace-fail \
    'ruff_exe = "ruff" + sysconfig.get_config_var("EXE")' \
    'return "${placeholder "$out"}/bin/ruff"'
```
?
