From: "ms0503" <ms0503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix dtdsdir and schemasdir in gio-2.0 pkgconfig
Date: Mon, 28 Apr 2025 16:25:49 +0000
Message-ID: <402463.rc2064046781@nixpkgs.nixlore.dev>
In-Reply-To: <402463.rc2063941254@nixpkgs.nixlore.dev>
References: <402463@nixpkgs.nixlore.dev> <402463.rc2063941254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402463#discussion_r2064046781
X-GitHub-Login: ms0503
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

Is it true?
I checked using `nix build nixpkgs#glib.out nixpkgs#glib.dev` and `glib-2.0/schemas` exists in `dev`.
Is this a problem in my environment?
