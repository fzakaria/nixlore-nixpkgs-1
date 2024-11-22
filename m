From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 21:38:17 +0000
Message-ID: <355053.rc1854749666@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1854680878@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1854680878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1854749666
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
> @@ -2,8 +2,8 @@ yarnConfigHook(){
>      echo "Executing yarnConfigHook"
>  
>      # Use a constant HOME directory
> -    mkdir -p /tmp/home
> -    export HOME=/tmp/home
> +    mkdir -p $TMP/home
> +    export HOME=$TMP/home

See https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1850230901 and https://nix.dev/manual/nix/2.18/language/derivations
$TMP = $TMPDIR = $TEMPDIR = $TEMP

I'll add the quotes 👍
