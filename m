From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 13 Dec 2024 20:50:24 +0000
Message-ID: <364692.rc1884528575@nixpkgs.nixlore.dev>
In-Reply-To: <364692.rc1884193875@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.rc1884193875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1884528575
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  libadwaita,
> +  xorg,
> +}:
> +let
> +  fqpn = "com.github.joseexposito.touche";
> +in
> +stdenv.mkDerivation (finalAttrs: {

buildNpmPackage assumes a lot of things (such as packages will be built via npm) that are just not true here with a GNOME-style Meson setup. Other GNOME/GTK apps in Nixpkgs, regardless of language (C++/Rust/Python/...) follow similar setups.
