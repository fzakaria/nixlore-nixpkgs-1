From: "Seldaek" <Seldaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: update `composer validate` steps
Date: Tue, 05 Mar 2024 21:16:05 +0000
Message-ID: <293582.rc1513510408@nixpkgs.nixlore.dev>
In-Reply-To: <293582.patch.b2af238d31a2@nixpkgs.nixlore.dev>
References: <293582@nixpkgs.nixlore.dev> <293582.patch.b2af238d31a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293582#discussion_r1513510408
X-GitHub-Login: Seldaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/php-script-utils.bash b/pkgs/build-support/php/hooks/php-script-utils.bash
> @@ -13,7 +13,28 @@ setComposeRootVersion() {
> [...]
> +            echo -e '\e[33mMake sure that the file composer.json is valid.\e[0m'
> +            echo
> +            echo -e '\e[33mThis check is not blocking, but it is recommended to fix the issue.\e[0m'
> +            echo
> +        fi
> +    fi
> +
> +    if ! composer validate --strict --no-ansi --no-interaction --quiet --check-lock; then

I'd add --no-check-all here as well for consistency. And --check-lock I am not sure.. What happens if you have no lock file? I guess it's not packageable as a nix package without a lock file, so this is probably fine.
