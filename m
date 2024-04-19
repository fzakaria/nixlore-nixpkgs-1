From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 11:12:31 +0000
Message-ID: <305256.rc1572213153@nixpkgs.nixlore.dev>
In-Reply-To: <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.patch.d223bbccbef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572213153
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -62,24 +64,25 @@ let
> [...]
>          composerNoScripts = previousAttrs.composerNoScripts or true;
>          composerStrictValidation = previousAttrs.composerStrictValidation or true;
>        };
>  
> -      COMPOSER_CACHE_DIR="/dev/null";
> -      COMPOSER_DISABLE_NETWORK="1";
> -      COMPOSER_MIRROR_PATH_REPOS="1";
> +      COMPOSER_CACHE_DIR = "/dev/null";

Also unrelated but this should go to `env`: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/environment-variables-go-to-env.md
