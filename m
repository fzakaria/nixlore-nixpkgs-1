From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_latest-libre: 19812 -> 19835
Date: Wed, 02 Jul 2025 15:09:25 +0000
Message-ID: <418293.rc2180309791@nixpkgs.nixlore.dev>
In-Reply-To: <418293.rc2179424803@nixpkgs.nixlore.dev>
References: <418293@nixpkgs.nixlore.dev> <418293.rc2179424803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418293#discussion_r2180309791
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-libre.sh b/pkgs/os-specific/linux/kernel/update-libre.sh
> @@ -16,15 +15,16 @@ if [ "$old_rev" = "$rev" ]; then
>      exit 0
>  fi
>  
> +old_hash="$(grep -o 'hash = ".*"' "$path" | awk -F'"' '{print $2}')"
>  sha256="$(QUIET=1 nix-prefetch-svn "$svn_url" "$rev" | tail -1)"
> +new_hash="$(nix hash convert --to sri --hash-algo sha256 "$sha256")"

Sure. This is all over nixpkgs btw. Opened https://github.com/NixOS/nixpkgs/pull/421823 to resolve that 🤢
