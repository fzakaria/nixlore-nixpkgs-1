From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyright: repackage using buildNpmPackage
Date: Thu, 18 Apr 2024 13:35:48 +0000
Message-ID: <302680.rc1570770638@nixpkgs.nixlore.dev>
In-Reply-To: <302680.patch.3d95a24d44c3@nixpkgs.nixlore.dev>
References: <302680@nixpkgs.nixlore.dev> <302680.patch.3d95a24d44c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302680#discussion_r1570770638
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyright/update.sh b/pkgs/by-name/py/pyright/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +    # Extract the current npmDepsHash for this sourceRoot
> +    existing_hash=$(grep -A1 "$source_root_line" "$FILE_PATH" | grep 'npmDepsHash' | sed -e 's/^.*npmDepsHash = "\(.*\)";$/\1/')
> +
> +    # Call the function to download and update the hash
> +    update_hash "$source_root_path" "$existing_hash"
> +done < "$FILE_PATH"
> +
> +rm -r "$TEMP_DIR"

It's good practice to use trap to guarantee execution. Like:

> trap "rm -r $TEMP_DIR" EXIT

`trap` should be executed at beginning before some command fails, such that clean-up will happen anyway. (At line 13, just after `mktemp -d` would be good enough.)
