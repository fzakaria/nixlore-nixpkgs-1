From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: make validation check a non blocking process
Date: Sat, 21 Oct 2023 02:15:45 +0000
Message-ID: <262388.rc1367602947@nixpkgs.nixlore.dev>
In-Reply-To: <262388.patch.46a7c4cade9d@nixpkgs.nixlore.dev>
References: <262388@nixpkgs.nixlore.dev> <262388.patch.46a7c4cade9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262388#discussion_r1367602947
X-GitHub-Login: yu-re-ka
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

Are you _sure_ that on mismatch it will not silently update the composer.lock and download a random/latest version of the dependencies?
