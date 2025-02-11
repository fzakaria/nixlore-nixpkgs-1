From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Tue, 11 Feb 2025 20:09:16 +0000
Message-ID: <381219.rc1951525849@nixpkgs.nixlore.dev>
In-Reply-To: <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev> <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1951525849
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -1,62 +1,74 @@
> [...]
> -    platforms = platforms.all;
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ ruuda ];
> +    platforms = lib.platforms.all;
> +    license = with lib.licenses; [
> +      bsd3
> +      fdl13Only
> +      gpl2Only

In [at least this file](https://github.com/xiph/flac/blob/1507800de4b70e21be71f38caa0d9079d0bc6e45/examples/c/decode/file/main.c#L5-L8), it’s GPL 2 or later.
