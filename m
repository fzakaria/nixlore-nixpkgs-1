From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lessc: repackage with buildNpmPackage
Date: Fri, 22 Nov 2024 14:17:19 +0000
Message-ID: <323705.rc1853983470@nixpkgs.nixlore.dev>
In-Reply-To: <323705.rc1853919572@nixpkgs.nixlore.dev>
References: <323705@nixpkgs.nixlore.dev> <323705.rc1853919572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323705#discussion_r1853983470
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lessc/plugins/clean-css/update.sh b/pkgs/by-name/le/lessc/plugins/clean-css/update.sh
> @@ -0,0 +1,31 @@
> [...]
> +
> +prev_npm_hash="$(
> +  nix-instantiate "$NIXPKGS_DIR" \
> +  --eval --json -A lessc.plugins.clean-css.npmDepsHash \
> +  | jq -r .
> +)"
> +new_npm_hash="$(prefetch-npm-deps "$src/package-lock.json")"
> +sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "$PACKAGE_DIR/default.nix"

I consciously choose not to use sed because this assumes `$prev_npm_hash` is a BRE.
It's a fixed string so I choose to use a program that allows me to encode that.
