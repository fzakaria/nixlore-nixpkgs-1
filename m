From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sat, 30 Mar 2024 12:28:07 +0000
Message-ID: <298042.rc1545329859@nixpkgs.nixlore.dev>
In-Reply-To: <298042.rc1544562053@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.rc1544562053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1545329859
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
> @@ -1,19 +1,29 @@
> [...]
> +#!nix-shell -i bash -p curl gnused nix nix-prefetch-url
>  
>  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
>  
> -latestVersion="$(curl -sL https://brave-browser-apt-release.s3.brave.com/dists/stable/main/binary-amd64/Packages | sed -r -n 's/^Version: (.*)/\1/p' | head -n1)"
> -latestVersionAarch64="$(curl -sL https://brave-browser-apt-release.s3.brave.com/dists/stable/main/binary-arm64/Packages | sed -r -n 's/^Version: (.*)/\1/p' | head -n1)"
> +latestVersion="$(curl -sL https://brave-browser-apt-release.s3.brave.com/dists/stable/main/binary-arm64/Packages | sed -r -n 's/^Version: (.*)/\1/p' | head -n1)"
> +hash="$(nix hash to-sri --type sha256 $(nix-prefetch-url --type sha256 https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-browser_${latestVersion}_arm64.deb))"

Nice find. I've made the changes to grab the hash from the `Packages` file instead.
