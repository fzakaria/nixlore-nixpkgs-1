From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 22 Feb 2025 05:21:59 +0000
Message-ID: <376299.rc1966444703@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc1965258306@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc1965258306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1966444703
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
> +        --offline \

> As far as I know, there is no flag named `—offline` that can be used after `bun install`.
> 
> https://bun.sh/docs/cli/install
> To be honest, Bun isn’t quite ready for offline installation from tarballs like other tools. That means Bun isn’t fully reproducible.
> 
> [oven-sh/bun#7956](https://github.com/oven-sh/bun/issues/7956)

Oh I see, for some reason I thought there was an `--offline` flag this might require https://github.com/oven-sh/bun/issues/7956 before this pr can release. 
CC @getchoo
