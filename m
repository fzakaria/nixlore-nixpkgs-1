From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 16 Aug 2025 10:53:09 +0000
Message-ID: <425219.rc2280355630@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2280355630
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/update.sh b/pkgs/games/anki/update.sh
> @@ -0,0 +1,80 @@
> [...]
> +sed -i -E -e "s#yarnHash = \".*\"#yarnHash = \"$YARN_HASH\"#" ${scriptDir}/default.nix
> +
> +echo "yarnHash updated"
> +echo "Regenerating uv-deps.json"
> +
> +
> +curl -o uv.lock "https://raw.githubusercontent.com/ankitects/anki/refs/tags/$ver/uv.lock"
> +tq -f ./uv.lock --output json '.' | jq '.. | objects | .url | select(. != null)' -cr > uv.urls

Should we perhaps remove pyqt deps from the list? it would be useless to download them if they're not gonna be used in the end. Unless they need to be there, else the build tools complain.
