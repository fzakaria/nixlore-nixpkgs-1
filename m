From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] brave: 1.71.121 -> 1.71.123; refactor and nixfmt-rfc-style
Date: Sat, 09 Nov 2024 18:31:45 +0000
Message-ID: <354114.rc1835484380@nixpkgs.nixlore.dev>
In-Reply-To: <354114.patch.d037904ba3ed@nixpkgs.nixlore.dev>
References: <354114@nixpkgs.nixlore.dev> <354114.patch.d037904ba3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354114#discussion_r1835484380
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave/update.sh b/pkgs/by-name/br/brave/update.sh
> @@ -3,15 +3,13 @@
>  
>  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
>  
> -latestVersionAarch64="$(curl -sL https://brave-browser-apt-release.s3.brave.com/dists/stable/main/binary-arm64/Packages \
> -    | sed -r -n 's/^Version: (.*)/\1/p' | head -n1)"
> +latestVersion="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/brave/brave-browser/releases/latest" | jq -r '.tag_name' | sed 's/^v//')"

Do you need to add jq to the packages in nix-shell at the top of this file?
