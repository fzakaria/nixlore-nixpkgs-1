From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Tue, 27 May 2025 11:52:16 +0000
Message-ID: <391836.rc2108984198@nixpkgs.nixlore.dev>
In-Reply-To: <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2108984198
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

Maybe we can take the risk and disable these too by default? Disabling these in an overlay would require lots of rebuilds, and being able to use compression and the scripts, is something that would be required for specific applications, and a user that needs these features can build and use a modified version of `kbd` just for that.
