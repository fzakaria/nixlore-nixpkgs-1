From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 23 Feb 2026 15:38:14 +0000
Message-ID: <376299.rc2841544788@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2838978045@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2838978045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2841544788
X-GitHub-Login: eveeifyeve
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

It supposed to be unpacking to `$bunDeps`. The reason as to why it's not is because it doesn't have a root dir. Please have a look at @getchoo review if your unsure.
