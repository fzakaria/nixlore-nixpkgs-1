From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 23 Feb 2026 03:51:16 +0000
Message-ID: <376299.rc2838978045@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2838978045
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,55 @@
> [...]
> +    echo "Configuring bun store"
> +
> +    HOME=$(mktemp -d)
> +    BUN_INSTALL_CACHE_DIR=$(mktemp -d)
> +    export HOME BUN_INSTALL_CACHE_DIR
> +
> +    cp -Tr "$bunDepsCopy" "$BUN_INSTALL_CACHE_DIR"
> +    chmod -R +w "$BUN_INSTALL_CACHE_DIR"

Why exactly are we creating 2 copies of the unpacked FOD? Couldn't we just unpack into a temp dir and point BUN_INSTALL_CACHE_DIR at it?
