From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: generate loaders.cache even when cross compiling
Date: Wed, 05 Mar 2025 10:27:17 +0000
Message-ID: <384957.rc1981121490@nixpkgs.nixlore.dev>
In-Reply-To: <384957.rc1969621766@nixpkgs.nixlore.dev>
References: <384957@nixpkgs.nixlore.dev> <384957.rc1969621766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384957#discussion_r1981121490
X-GitHub-Login: uninsane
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

i opened a new upstream [PR](https://gitlab.gnome.org/GNOME/librsvg/-/merge_requests/1095) for the gdk-pixbuf-loader & now just `fetchpatch`ing that.

that introspection patch made it super easy: thanks for linking it!
