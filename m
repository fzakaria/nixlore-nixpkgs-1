From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Tue, 27 May 2025 12:45:11 +0000
Message-ID: <391836.rc2109094802@nixpkgs.nixlore.dev>
In-Reply-To: <391836.rc2108984198@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.rc2108984198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2109094802
X-GitHub-Login: doronbehar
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
> +  # Allow disabling the unicode_start/unicode_stop utilities, which
> +  # unfortunately pull in bash into the closure.
> +  withScripts ? true,

> Other distros (Debian) ship these scripts as well. I would only feel comfortable disabling these by default, if we find out who actually needs them.
> 
> Another option would be to rewrite them in C.
> 
> See the code for details what they do: [legionus/kbd@`master`/src/unicode_start#L18](https://github.com/legionus/kbd/blob/master/src/unicode_start?rgh-link-date=2025-05-27T12%3A08%3A50Z#L18)

OK I see. I have an idea :) How about using multiple outputs? The `bin` output shouldn't be installed by default IIRC.
