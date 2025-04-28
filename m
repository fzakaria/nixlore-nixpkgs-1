From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix dtdsdir and schemasdir in gio-2.0 pkgconfig
Date: Mon, 28 Apr 2025 15:34:07 +0000
Message-ID: <402463.rc2063941254@nixpkgs.nixlore.dev>
In-Reply-To: <402463.patch.904bfd07770c@nixpkgs.nixlore.dev>
References: <402463@nixpkgs.nixlore.dev> <402463.patch.904bfd07770c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402463#discussion_r2063941254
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

This is definitely wrong. The package contains no schemas (not even in `dev` output).

The variable intentionally contains `datadir` variable, which projects can [replace](https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/) with their own `datadir` ([example](https://gitlab.gnome.org/GNOME/gvfs/-/blob/6d14d850e99a3addf5b2641b7df9475f96bb396b/meson.build#L266-268)) so that they know where in their prefix to install the schemas.
