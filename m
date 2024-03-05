From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: update `composer validate` steps
Date: Tue, 05 Mar 2024 21:17:19 +0000
Message-ID: <293582.rc1513511510@nixpkgs.nixlore.dev>
In-Reply-To: <293582.rc1513510408@nixpkgs.nixlore.dev>
References: <293582@nixpkgs.nixlore.dev> <293582.rc1513510408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293582#discussion_r1513511510
X-GitHub-Login: drupol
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

There must be a `composer.lock` indeed.

Why adding the `--no-check-all` here? I don't understand.
