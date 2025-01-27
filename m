From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:29:26 +0000
Message-ID: <376299.rc1930000301@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1930000301
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +      echo "Error: 'bunDeps' must be set when using bunConfigHook."
> +      exit 1
> +    fi
> +
> +    echo "Configuring bun store"
> +
> +    export HOME=$(mktemp -d)
> +    export BUN_INSTALL_CACHE_DIR=$(mktemp -d)

```suggestion
    HOME=$(mktemp -d)
    BUN_INSTALL_CACHE_DIR=$(mktemp -d)
    export HOME BUN_INSTALL_CACHE_DIR
```
https://www.shellcheck.net/wiki/SC2155
