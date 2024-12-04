From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-24.11] GNOME updates 2024-12-01
Date: Wed, 04 Dec 2024 19:41:59 +0000
Message-ID: <361570.rc1870182310@nixpkgs.nixlore.dev>
In-Reply-To: <361570.patch.74f55c1a7802@nixpkgs.nixlore.dev>
References: <361570@nixpkgs.nixlore.dev> <361570.patch.74f55c1a7802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361570#discussion_r1870182310
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
> @@ -78,6 +78,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # so misses GIR files when started. By re-pointing from the gjs
> +    # entry point to the wrapped binary we get back to a wrapped
> +    # binary.
> +    substituteInPlace "data/org.gnome.Maps.service.in" \
> +      --replace-fail "Exec=@pkgdatadir@/@app-id@" \
> +                     "Exec=$out/bin/gnome-maps"
> +  '';
> +

This part is already present in this file.
