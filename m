From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Thu, 21 Nov 2024 11:27:17 +0000
Message-ID: <355053.rc1851878916@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.aef15357994b@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.aef15357994b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1851878916
X-GitHub-Login: the-sun-will-rise-tomorrow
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

This doesn't work when `yarnLock` is provided via a path, e.g. `yarnLock = src/yarn.lock;`. In this case, it will be copied to the Nix store, so it will have a path like `/nix/store/fv6mn0y55ig62k43021j2vaii3qf5fpy-yarn.lock`. In turn this will cause `DIR=/nix/store` and the following `cp` to fail.
