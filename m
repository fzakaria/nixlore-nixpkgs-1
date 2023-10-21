From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: make validation check a non blocking process
Date: Sat, 21 Oct 2023 08:45:10 +0000
Message-ID: <262388.rc1367691709@nixpkgs.nixlore.dev>
In-Reply-To: <262388.rc1367602947@nixpkgs.nixlore.dev>
References: <262388@nixpkgs.nixlore.dev> <262388.rc1367602947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262388#discussion_r1367691709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/composer-repository-hook.sh b/pkgs/build-support/php/hooks/composer-repository-hook.sh
> @@ -65,7 +65,16 @@ composerRepositoryBuildHook() {
>  composerRepositoryCheckHook() {
>      echo "Executing composerRepositoryCheckHook"
>  
> -    composer validate --no-ansi --no-interaction
> +    if ! composer validate --strict --no-ansi --no-interaction --quiet; then

Yes 100% sure. It won't alter the reproducible behaviour since Composer basically download what's in `composer.lock` only.
