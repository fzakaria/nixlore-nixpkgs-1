From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gzdoom: add darwin support
Date: Fri, 14 Feb 2025 21:54:51 +0000
Message-ID: <382087.rc1956761232@nixpkgs.nixlore.dev>
In-Reply-To: <382087.patch.f01992f743bb@nixpkgs.nixlore.dev>
References: <382087@nixpkgs.nixlore.dev> <382087.patch.f01992f743bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382087#discussion_r1956761232
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
> @@ -85,43 +93,75 @@ stdenv.mkDerivation rec {
> [...]
> -      desktopName = "GZDoom";
> -      comment = meta.description;
> -      icon = "gzdoom";
> -      categories = [ "Game" ];
> -    })
> -  ];
> +in
> +stdenv.mkDerivation (

This looks needlessly complex and unintuitive. Please just use `lib.optionals` and conditionals in-place inside a single derivation attrset.
