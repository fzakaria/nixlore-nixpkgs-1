From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Sat, 22 Mar 2025 00:00:15 +0000
Message-ID: <391836.rc2008491811@nixpkgs.nixlore.dev>
In-Reply-To: <391836.rc2007598774@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.rc2007598774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2008491811
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -13,10 +13,18 @@
> [...]
> +  withCompression ? true,
> +  # Allow disabling the obsolete unicode_start/unicode_stop utilities,
> +  # which unfortunately pull in bash into the closure.
> +  withObsolete ? true,
>  }:
>  
>  stdenv.mkDerivation rec {
> +  strictDeps = true;

They are picked up and then it still doesn't work. Now it's fixed.
