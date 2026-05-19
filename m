From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 19 May 2026 04:57:37 +0000
Message-ID: <376299.rc3263759081@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc1929999711@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc1929999711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r3263759081
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +      pushd "$bunRoot"
> +    fi
> +
> +    if [ -z "${bunDeps-}" ]; then
> +      echo "Error: 'bunDeps' must be set when using bunConfigHook."
> +      exit 1
> +    fi
> +

This doesn't work as it's a tarball and doesn't get to the same directory. See `unpackFile` for more info.
