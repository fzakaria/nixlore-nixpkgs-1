From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Fri, 18 Jul 2025 11:44:43 +0000
Message-ID: <425068.rc2215846701@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2215823666@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2215823666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2215846701
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -940,7 +940,9 @@ Update scripts are to be invoked by the [automatic package update script](../mai
>  You can run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository for information on how to use it.
>  `update.nix` offers several modes for selecting packages to update, and it will execute update scripts for all matched packages that have an `updateScript` attribute.
>  
> -Each update script will be passed the following environment variables:
> +Update scripts will be run inside the [Nixpkgs development shell](../shell.nix),
> +providing access to some useful tools for CI.
> +Furthermore each update script will be passed the following environment variables:

This is actually intentional. The origin of the "one sentence per line" convention is [Semantic Line Breaks](https://sembr.org/), which specifies:

> 4. A semantic line break must occur after a sentence, as punctuated by a period (.), exclamation mark (!), or question mark (?).
> 5. A semantic line break should occur after an independent clause as punctuated by a comma (,), semicolon (;), colon (:), or em dash (—).

So it's really "at most one sentence", not "exactly one sentence", which makes sense considering the motivation of making it easier to review :)
