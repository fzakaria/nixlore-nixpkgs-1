From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 20 Nov 2024 08:53:37 +0000
Message-ID: <355053.rc1849874981@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1849847398@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1849847398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1849874981
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh
> @@ -0,0 +1,30 @@
> +yarnBerryConfigHook(){
> +    echo "Executing yarnBerryConfigHook"
> +
> +    # Use a constant HOME directory
> +    mkdir -p /tmp/home
> +    export HOME=/tmp/home

> Sorry if I missed this in another comment, but why is this necessary? Would `$NIX_BUILD_TOP`/`$TMP` not work here?

Hmm I'm not sure that `NIX_BUILD_TOP` is a good idea, see https://github.com/NixOS/nixpkgs/issues/189691 . And the idea here I think is to use a constant and known temporary directory (not using `mktemp -d`). I don't remember exactly what were the issues I had when I added that in [`a84f3ca` (#318015)](https://github.com/NixOS/nixpkgs/pull/318015/commits/a84f3ca3d824b306ab3080b11495327763d7f2f4) , but I'm open to debate this. Is $TMP an environment variable that is constant for every derivation build?
