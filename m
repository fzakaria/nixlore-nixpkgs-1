From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 21:38:48 +0000
Message-ID: <355053.rc1854751592@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1854699512@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1854699512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1854751592
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -132,22 +138,61 @@ in
> [...]
>  
> +              export HOME="$NIX_BUILD_TOP"
> +              export YARN_ENABLE_TELEMETRY=0
>                yarnLock=''${yarnLock:=$PWD/yarn.lock}
> -              mkdir -p $out
> -              (cd $out; prefetch-yarn-deps --verbose --builder $yarnLock)
> +              DIR=$(dirname $yarnLock)
> +              if [ $DIR = "/nix/store" ]; then

good point
