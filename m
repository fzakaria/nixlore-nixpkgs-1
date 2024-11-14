From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibm-plex: 6.4.0 -> 1.1.0, add @ryanccn as maintainer
Date: Thu, 14 Nov 2024 13:51:37 +0000
Message-ID: <355652.rc1842257288@nixpkgs.nixlore.dev>
In-Reply-To: <355652.patch.18ad5961d2b8@nixpkgs.nixlore.dev>
References: <355652@nixpkgs.nixlore.dev> <355652.patch.18ad5961d2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355652#discussion_r1842257288
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibm-plex/update.sh b/pkgs/by-name/ib/ibm-plex/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +)
> +
> +latest_release=$(curl --silent https://api.github.com/repos/IBM/plex/releases/latest)
> +version=$(jq -r '.tag_name | sub("^@ibm/[\\w-]+@"; "")' <<<"$latest_release")
> +
> +dirname="$(dirname "$0")"
> +echo \""${version}"\" >"$dirname/version-new.nix"
> +if diff -q "$dirname/version-new.nix" "$dirname/version.nix"; then

Pretty sure you can just do `nix-instantiate --eval` magic to get the current package version
