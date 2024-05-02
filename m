From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] invidious: 0.20.1-unstable-2024-04-10 -> 2.20240427
Date: Thu, 02 May 2024 09:06:02 +0000
Message-ID: <307083.rc1587308400@nixpkgs.nixlore.dev>
In-Reply-To: <307083.patch.9e0ab0983a91@nixpkgs.nixlore.dev>
References: <307083@nixpkgs.nixlore.dev> <307083.patch.9e0ab0983a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307083#discussion_r1587308400
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -37,38 +36,34 @@ if [ ! -d "$git_dir" ]; then
> [...]
> +if [ "$new_version" = "$old_version" ]; then
>      info "$pkg is up-to-date."
>      exit
>  fi
> 
> +commit="$(git -C "$git_dir" rev-list "$new_tag" --max-count=1 --abbrev-commit)"
> +date="$(git -C "$git_dir" log -1 --format=%cd --date=format:%Y.%m.%d)"
> +json_set '.invidious.version_string' "$date-$commit"

storing this combined entry, only to split it again with nix strikes me as being unstructured and being prone to error. How about splitting it into a `commit` and `date` field?
