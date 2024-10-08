From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Tue, 08 Oct 2024 21:47:46 +0000
Message-ID: <337545.rc1792549801@nixpkgs.nixlore.dev>
In-Reply-To: <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev> <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#discussion_r1792549801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
> @@ -106,7 +106,4 @@ echo "Creating gemset.nix"
>  bundix --lockfile="$SOURCE_DIR/Gemfile.lock" --gemfile="$SOURCE_DIR/Gemfile"
>  echo "" >> gemset.nix  # Create trailing newline to please EditorConfig checks
>  
> -echo "Creating yarn-hash.nix"
> -YARN_HASH="$(prefetch-yarn-deps "$SOURCE_DIR/yarn.lock")"
> -YARN_HASH="$(nix hash to-sri --type sha256 "$YARN_HASH")"
> -sed -i "s/sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=/$YARN_HASH/g" source.nix
> +echo "Required manual update of yarn-hash"

```suggestion
echo "Required manual update of yarn-hash"
exit 1
```
to not allow r-ryantm to update the package with a wrong hash
