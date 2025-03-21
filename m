From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Fri, 21 Mar 2025 22:07:56 +0000
Message-ID: <391836.rc2008402437@nixpkgs.nixlore.dev>
In-Reply-To: <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2008402437
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -39,6 +47,8 @@ stdenv.mkDerivation rec {
>        "--enable-libkeymap"
>        "--disable-nls"
>      ]
> +    # Compression support is autodetected because gzip et al. are in stdenv.
> +    ++ lib.optional (!withCompression) "--disable-compress"

For consistency, use lib.optionals
