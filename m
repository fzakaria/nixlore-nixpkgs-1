From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 19 May 2026 04:51:44 +0000
Message-ID: <376299.rc3263737339@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2838978045@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2838978045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r3263737339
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

> Hold on, aren't we unpacking from bunDeps to the current working directory? The location of the folder is then stored in bunDepsCopy where the content is then copied to Bun_install_cache_Dir.
> 
> This seems a bit unnecessarily complicated.
> 
> Why not something like this:
> 
> ```
> HOME=$(mktemp -d)
> pushd $(mktemp - d)
> unpackFile "$bunDeps"
> export BUN_INSTALL_CACHE_DIR="$(realpath "$(stripHash "$bunDeps")")"
> popd
> ```

@kuflierl Does that even work?
