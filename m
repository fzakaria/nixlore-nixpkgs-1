From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 23 Feb 2026 06:46:10 +0000
Message-ID: <376299.rc2839305357@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2839305357
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,55 @@
> [...]
> +
> +    if [ -z "${bunDeps-}" ]; then
> +      echo "Error: 'bunDeps' must be set when using bunConfigHook."
> +      exit 1
> +    fi
> +
> +    # `bunDeps` should be a tarball
> +    unpackFile "$bunDeps"

Known problem: This is not unpacking to $bunDeps which is not correct in fetcher.
