From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: minimize package-lock.json
Date: Wed, 11 Jun 2025 04:37:55 +0000
Message-ID: <414404.rc2139173604@nixpkgs.nixlore.dev>
In-Reply-To: <414404.rc2138630661@nixpkgs.nixlore.dev>
References: <414404@nixpkgs.nixlore.dev> <414404.rc2138630661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414404#discussion_r2139173604
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/update.bash b/pkgs/by-name/ty/typescript/update.bash
> @@ -1,16 +1,18 @@
> [...]
> +# npmDepsHash=$(prefetch-npm-deps ./package-lock.json) # Cannot use this way, How to specify forceEmptyCache here?
>  cd -
>  
>  # Update version and hashes
>  nix-update "$PNAME" --version "$version"
> -sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'"$npmDepsHash"'"#' -i "$PKG_DIR/package.nix"
> +# sed -E 's#\bnpmDepsHash = ".*?"#npmDepsHash = "'"$npmDepsHash"'"#' -i "$PKG_DIR/package.nix" # Comment-out if prefetch-npm-deps useable
> +echo "You should manually update npmDepsHash"

Fixed unintended rebasing. https://github.com/NixOS/nixpkgs/compare/c8aa40215ff2b66c10a2b5924237886a41f8701b..34f0b6850bc65c3799cabb8d4792f051a42d8d5e should be better diff
