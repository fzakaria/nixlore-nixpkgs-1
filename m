From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: fix build failure
Date: Sat, 17 May 2025 16:21:55 +0000
Message-ID: <407835.rc2094159857@nixpkgs.nixlore.dev>
In-Reply-To: <407835.rc2094140513@nixpkgs.nixlore.dev>
References: <407835@nixpkgs.nixlore.dev> <407835.rc2094140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407835#discussion_r2094159857
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrencode/package.nix b/pkgs/by-name/qr/qrencode/package.nix
> @@ -20,21 +22,32 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
> +    test -d m4 || mkdir m4
> +    ${autoconf}/bin/autoheader
> +    ${automake}/bin/aclocal
> +    ${libtool}/bin/libtoolize --automake --copy
> +    ${automake}/bin/automake --add-missing --copy
> +    ${autoconf}/bin/autoconf
> +  '';
> +

I didn't know about that! Thanks for the tip! `autoreconfHook` works just fine. I'll update the PR shortly.
