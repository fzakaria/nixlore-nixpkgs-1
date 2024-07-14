From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2-bin: added passthru.updateScript
Date: Sun, 14 Jul 2024 21:22:59 +0000
Message-ID: <326590.rc1677207322@nixpkgs.nixlore.dev>
In-Reply-To: <326590.rc1676959378@nixpkgs.nixlore.dev>
References: <326590@nixpkgs.nixlore.dev> <326590.rc1676959378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326590#discussion_r1677207322
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2-bin/update.sh b/pkgs/by-name/pc/pcsx2-bin/update.sh
> @@ -0,0 +1,13 @@
> [...]
> +version="$(curl --silent "https://api.github.com/repos/PCSX2/pcsx2/releases" | jq '.[0].tag_name' --raw-output | sed 's/^v//')"
> +
> +if [ "$version" == "null" ]; then
> +    echo "error: could not fetch pcsx2 latest version from GitHub API" >&2
> +    exit 1
> +fi
> +
> +update-source-version pcsx2-bin "$version"

I think so: https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/scripts/update-source-version#L217-L223
