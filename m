From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 14:43:58 +0000
Message-ID: <290715.rc1590332196@nixpkgs.nixlore.dev>
In-Reply-To: <290715.r2039705620@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.r2039705620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590332196
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -0,0 +1,44 @@
> [...]
> +
> +    echo "Configuring pnpm store"
> +
> +    export HOME=$(mktemp -d)
> +    export STORE_PATH=$(mktemp -d)
> +
> +    cp -Tr "$pnpmDeps" "$STORE_PATH"
> +    chmod -R +w "$STORE_PATH"

before copying these over, we should probably make sure the lockfile in the source and dependency derivation are the same -- similar to [npmConfigHook](https://github.com/NixOS/nixpkgs/blob/c12b90be95acc0ab9102098d34ffb6dcb52cc55b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh#L34)
