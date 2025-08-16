From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 16 Aug 2025 10:39:10 +0000
Message-ID: <425219.rc2280351237@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2280351237
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/update.sh b/pkgs/games/anki/update.sh
> @@ -0,0 +1,80 @@
> [...]
> +  tag="$2"
> +else
> +  tag="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s 'https://api.github.com/repos/ankitects/anki/releases' | jq -r  'map(select(.prerelease == false)) | .[0].tag_name')"
> +fi
> +
> +nixpkgs="$(git rev-parse --show-toplevel)"
> +
> +ver=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).anki.version" | tr -d '"')

If you want to use this script as standalone, it makes sense to get `version` this way, but currently it will always get the old version since `tag` isn't used.
