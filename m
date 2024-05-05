From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 20:40:11 +0000
Message-ID: <290715.rc1590410359@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590332196@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590332196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590410359
X-GitHub-Login: Scrumplex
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

We don't actually ship the `pnpm-lock.yaml` in the FOD. I don't think it matters much here, as a different lock file is certainly going to cause an installation failure, as not all packages will be available.
