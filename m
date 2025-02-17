From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Mon, 17 Feb 2025 10:22:33 +0000
Message-ID: <382627.rc1957978453@nixpkgs.nixlore.dev>
In-Reply-To: <382627.rc1957409271@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.rc1957409271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1957978453
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -163,29 +188,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      fuse3
> +      gdk-pixbuf
> +      gpgme
> +      gsettings-desktop-schemas
> +      json-glib
> +      libarchive
> +      libcap
> +      librsvg # for flatpak-validate-icon

No? It's a library used by a program built by this package for the host system. Why would it be a native build input?

It's also unrelated to this PR — the only reason it shows up in the diff is that the formatter moved things around.
