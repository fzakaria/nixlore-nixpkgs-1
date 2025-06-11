From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: minimize package-lock.json
Date: Wed, 11 Jun 2025 04:30:48 +0000
Message-ID: <414404.rc2139168160@nixpkgs.nixlore.dev>
In-Reply-To: <414404.rc2138630661@nixpkgs.nixlore.dev>
References: <414404@nixpkgs.nixlore.dev> <414404.rc2138630661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414404#discussion_r2139168160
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

Ah, sorry included rebasing.
