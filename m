From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zint: split library and GUI
Date: Thu, 15 May 2025 13:09:16 +0000
Message-ID: <407308.rc2091136741@nixpkgs.nixlore.dev>
In-Reply-To: <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
References: <407308@nixpkgs.nixlore.dev> <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407308#discussion_r2091136741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zint-qt/package.nix b/pkgs/by-name/zi/zint-qt/package.nix
> @@ -64,8 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Barcode generating tool and library";
>      longDescription = ''
>        The Zint project aims to provide a complete cross-platform open source
> -      barcode generating solution. The package currently consists of a Qt based
> -      GUI, a CLI command line executable and a library with an API to allow
> +      barcode generating solution. The package currently consists of ''
> +    + lib.optionalString withGUI "a Qt based GUI, " + ''a CLI command line executable and a library with an API to allow

nixfmt does not like this, maybe just use string interpolation.
