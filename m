From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=5F7zz:_24.05_=E2=86=92_24.06?=
Date: Sun, 09 Jun 2024 17:09:41 +0000
Message-ID: <318506.rc1632353878@nixpkgs.nixlore.dev>
In-Reply-To: <318506.patch.874242dca32c@nixpkgs.nixlore.dev>
References: <318506@nixpkgs.nixlore.dev> <318506.patch.874242dca32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318506#discussion_r1632353878
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/update.sh b/pkgs/tools/archivers/7zz/update.sh
> @@ -14,37 +11,7 @@ if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
> [...]
> -sed -i "s@free = \"$OLD_FREE_HASH\";@free = \"$NEW_FREE_HASH\";@" "$DRV_DIR/default.nix"
> -echo "updating unfree hash"
> -sed -i "s@unfree = \"$OLD_UNFREE_HASH\";@unfree = \"$NEW_UNFREE_HASH\";@" "$DRV_DIR/default.nix"
> -
> -echo "done"
> +update-source-version _7zz "$NEW_VERSION"
> +# Reset version or update will not be performed.
> +update-source-version _7zz.unfree 0 "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="

rest lgtm, but I didn't understand this line?
