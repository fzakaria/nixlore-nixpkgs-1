From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Fri, 29 Mar 2024 14:14:25 +0000
Message-ID: <298042.rc1544562053@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1544562053
X-GitHub-Login: AndersonTorres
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

Split such long, nested commands in smaller chunks.
One-liners are nice to amaze people, but not nice to maintain.

P.S.: the https://brave-browser-apt-release.s3.brave.com/dists/stable/main/binary-amd64/Packages file contains a line with the SHA256 hash, obviating the need of downloading the whole artifact. Feel free to test the idea!
