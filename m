From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Thu, 21 Nov 2024 15:49:34 +0000
Message-ID: <355053.rc1852393638@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1851878916@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1851878916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1852393638
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -132,22 +138,52 @@ in
> [...]
> +              export YARN_ENABLE_TELEMETRY=0
>                yarnLock=''${yarnLock:=$PWD/yarn.lock}
> -              mkdir -p $out
> -              (cd $out; prefetch-yarn-deps --verbose --builder $yarnLock)
> -
> -              runHook postBuild
> +              DIR=$(dirname $yarnLock)
> +              cp $DIR/yarn.lock $DIR/package.json $HOME/

@the-sun-will-rise-tomorrow is correct that the current state in which `yarnLock` is the argument of the function is slightly misleading. Perhaps after all we should change the function signature of every `fetchYarnDeps` variant now? I'm sorry that I don't have time to put an effort in that myself, I'd have loved to help.
