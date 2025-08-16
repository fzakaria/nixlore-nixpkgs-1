From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 16 Aug 2025 10:46:55 +0000
Message-ID: <425219.rc2280353027@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2280353027
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/update.sh b/pkgs/games/anki/update.sh
> @@ -0,0 +1,80 @@
> [...]
> +fi
> +
> +if [[ -f missing-hashes.json ]]; then
> +  echo "Copying missing-hashes.json back into nixpkgs"
> +  cp missing-hashes.json "$nixpkgs/pkgs/games/anki"
> +fi
> +
> +sed -i -E -e "s#yarnHash = \".*\"#yarnHash = \"$YARN_HASH\"#" ${scriptDir}/default.nix

Just a nit, but I see some inconsistency between using `scriptDir` and `$nixpkgs/pkgs/games/anki`, which are essentially the same thing.
