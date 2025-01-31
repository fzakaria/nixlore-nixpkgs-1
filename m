From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lessc: repackage with buildNpmPackage
Date: Fri, 31 Jan 2025 17:34:39 +0000
Message-ID: <323705.rc1937655207@nixpkgs.nixlore.dev>
In-Reply-To: <323705.rc1853919572@nixpkgs.nixlore.dev>
References: <323705@nixpkgs.nixlore.dev> <323705.rc1853919572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323705#discussion_r1937655207
X-GitHub-Login: SuperSandro2000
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

BRE?

Using rust utils here worst case requires the update bot to require to compile them. We could also use substituteInPlace to have a small footprint.
