From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ostree: fix static
Date: Sun, 09 Feb 2025 17:52:51 +0000
Message-ID: <380595.rc1948158979@nixpkgs.nixlore.dev>
In-Reply-To: <380595.rc1948080077@nixpkgs.nixlore.dev>
References: <380595@nixpkgs.nixlore.dev> <380595.rc1948080077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380595#discussion_r1948158979
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
> @@ -33,10 +28,20 @@
> [...]
> +, withGjs ? lib.meta.availableOn stdenv.hostPlatform gjs
> +, gjs
> +, withGlibNetworking ? lib.meta.availableOn stdenv.hostPlatform glib-networking
> +, glib-networking
> +, withIntrospection ?
> +    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
> +    && stdenv.hostPlatform.emulatorAvailable buildPackages
> +, gtk-doc

Ah right — I was expecting it to become a conditional input, but it turns out it's needed unconditionally for the autoconf macros.  I've moved it back now.
