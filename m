From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 1.11.7 -> 2.0.6
Date: Fri, 07 Jun 2024 21:43:18 +0000
Message-ID: <307031.rc1631726774@nixpkgs.nixlore.dev>
In-Reply-To: <307031.rc1629375742@nixpkgs.nixlore.dev>
References: <307031@nixpkgs.nixlore.dev> <307031.rc1629375742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307031#discussion_r1631726774
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -35,123 +34,89 @@ let
> [...]
>        pnpm config set store-dir $out
> -      # use --ignore-script and --no-optional to avoid downloading binaries
> -      # use --frozen-lockfile to avoid checking git deps
> -      pnpm install --frozen-lockfile --no-optional --ignore-script
> +      # Some packages produce platform dependent outputs. We do not want to cache those in the global store
> +      pnpm config set side-effects-cache false
> +      # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
> +      pnpm install --frozen-lockfile --ignore-script --force

feel free to cherry pick from #318105 or rebase when/if it's merged
