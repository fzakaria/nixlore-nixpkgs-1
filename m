From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: generate loaders.cache even when cross compiling
Date: Tue, 25 Feb 2025 11:56:32 +0000
Message-ID: <384957.rc1969621766@nixpkgs.nixlore.dev>
In-Reply-To: <384957.patch.e98cee5f241e@nixpkgs.nixlore.dev>
References: <384957@nixpkgs.nixlore.dev> <384957.patch.e98cee5f241e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384957#discussion_r1969621766
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -164,6 +161,10 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://gitlab.gnome.org/GNOME/librsvg/-/issues/1150
>      substituteInPlace rsvg/meson.build \
>        --replace-fail 'requires: library_dependencies_sole,' 'requires: [cairo_dep, gio_dep, glib_dep, pixbuf_dep],'
> +
> +    # Upstream disables loaders.cache generation when cross-compiling, but unnecessarily so.
> +    substituteInPlace gdk-pixbuf-loader/meson.build \
> +      --replace-fail 'meson.is_cross_build()' 'false'

Upstream?
