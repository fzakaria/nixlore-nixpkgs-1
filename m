From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Tue, 27 May 2025 11:52:55 +0000
Message-ID: <391836.rc2108985359@nixpkgs.nixlore.dev>
In-Reply-To: <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2108985359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -13,10 +13,18 @@
> [...]
> +  withCompression ? true,
> +  # Allow disabling the unicode_start/unicode_stop utilities, which
> +  # unfortunately pull in bash into the closure.
> +  withScripts ? true,
>  }:
>  
>  stdenv.mkDerivation rec {
> +  strictDeps = true;

Nit: I find it very weird that this appears at the beginning (unfortunately we don't have official guidelines for that).
