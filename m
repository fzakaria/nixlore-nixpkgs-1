From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 10:20:19 +0000
Message-ID: <376299.rc2836053751@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2752943080@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2752943080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836053751
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,56 @@
> [...]
> +            bunInstallFlags+=("--filter=$ws")
> +        done
> +    fi
> +
> +    runHook preBunInstall
> +
> +    bun install \
> +        --registry=http://localhost \

The alternative is if bun implements a `--offline` flag which is a known issue here: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1965258306
