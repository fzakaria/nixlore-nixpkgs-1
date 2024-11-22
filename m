From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 21:17:34 +0000
Message-ID: <355053.rc1854680878@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.6eac70d6f377@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.6eac70d6f377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1854680878
X-GitHub-Login: winterqt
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

This should use `"$TMPDIR/home"` (quotes and `$TMPDIR`, not `$TMP`).
