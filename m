From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Fri, 21 Mar 2025 13:37:17 +0000
Message-ID: <391836.rc2007597289@nixpkgs.nixlore.dev>
In-Reply-To: <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2007597289
X-GitHub-Login: nikstur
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

Maybe `withScripts` is a more neutral wording
