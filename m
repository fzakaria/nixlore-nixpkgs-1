From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frankenphp: fix php extensions loading
Date: Sun, 10 Dec 2023 16:24:23 +0000
Message-ID: <273378.rc1421778706@nixpkgs.nixlore.dev>
In-Reply-To: <273378.rc1421778431@nixpkgs.nixlore.dev>
References: <273378@nixpkgs.nixlore.dev> <273378.rc1421778431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273378#discussion_r1421778706
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
> @@ -63,10 +64,15 @@ in buildGoModule rec {
> [...]
> -    # remove when https://github.com/dunglas/frankenphp/pull/331 is merged and released
> -    substituteInPlace ../frankenphp.go \
> -      --replace "darwin pkg-config: libxml-2.0 sqlite3" "darwin pkg-config: libxml-2.0"
> +  preFixup = ''
> +    mkdir -p $out/lib
> +    ln -s ${phpEmbedWithZts.extraInit} $out/lib/php.ini
> +
> +    ls -la $out/bin

Yup removed it already 👍
