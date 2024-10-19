From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snipaste: 2.9.2-Beta -> 2.10.2 + add update script
Date: Sat, 19 Oct 2024 03:06:54 +0000
Message-ID: <349305.rc1807170820@nixpkgs.nixlore.dev>
In-Reply-To: <349305.rc1806814361@nixpkgs.nixlore.dev>
References: <349305@nixpkgs.nixlore.dev> <349305.rc1806814361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349305#discussion_r1807170820
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snipaste/update.sh b/pkgs/by-name/sn/snipaste/update.sh
> @@ -0,0 +1,18 @@
> [...]
> +#!nix-shell -i bash -p bash curl coreutils jq common-updater-scripts
> +
> +latestTag=$(curl -sSfL https://www.snipaste.com/linux_version | jq -r ".subject")
> +latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
> +currentVersion=$(nix-instantiate --eval -E "with import ./. {}; snipaste.version" | tr -d '"')
> +
> +echo "latest  version: $latestVersion"
> +echo "current version: $currentVersion"

Removed these lines
