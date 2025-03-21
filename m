From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Fri, 21 Mar 2025 16:30:14 +0000
Message-ID: <391836.rc2007933875@nixpkgs.nixlore.dev>
In-Reply-To: <391836.rc2007597289@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.rc2007597289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2007933875
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -13,10 +13,18 @@
> [...]
>    zstd,
> +  bash,
>    gitUpdater,
> +  # This might be worthwhile to disable if the store lives on a compressed filesystem.
> +  withCompression ? true,
> +  # Allow disabling the obsolete unicode_start/unicode_stop utilities,
> +  # which unfortunately pull in bash into the closure.
> +  withObsolete ? true,

Yes, that's better. Fixed!
