From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 06 Aug 2024 17:30:41 +0000
Message-ID: <332752.rc1705891165@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1705891165
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -51,7 +51,11 @@
>    :::
>  */
>  drv:
> -{ formats, compressors }:
> +{
> +  formats,
> +  compressors,
> +  extraArgs ? "",

Presence of `extraArgs` means we will never be able to replace `find` with something else, as this broadens up the interface up to the point where we cannot reason how it works.

AFAIK from your comment earlier, would you like to exclude some extensions? If yes, how about `excludePatterns` or so?
