From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix dtdsdir and schemasdir in gio-2.0 pkgconfig
Date: Mon, 28 Apr 2025 17:13:13 +0000
Message-ID: <402463.rc2064124361@nixpkgs.nixlore.dev>
In-Reply-To: <402463.rc2063941254@nixpkgs.nixlore.dev>
References: <402463@nixpkgs.nixlore.dev> <402463.rc2063941254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402463#discussion_r2064124361
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
> @@ -306,6 +306,9 @@ stdenv.mkDerivation (finalAttrs: {
>      for i in $dev/bin/*; do
>        moveToOutput "share/bash-completion/completions/''${i##*/}" "$dev"
>      done
> +    substituteInPlace "$out/lib/pkgconfig/gio-2.0.pc" \
> +      --replace '${"$"}{datadir}/glib-2.0/schemas' "$dev/share/glib-2.0/schemas" \

I do not think it is necessary for all variables in pkg-config file to point to an existing directory. You will find quite a few where it is not the case, especially with variables describing a directory meant for other projects to install files to.
