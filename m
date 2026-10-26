From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 07:23:47 +0000
Message-ID: <363992.rc4374824432@nixpkgs.nixlore.dev>
In-Reply-To: <363992.r5648423412@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.r5648423412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r4374824432
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/update.nix b/pkgs/by-name/ze/zen-browser/update.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # retriving latest released version
> +  #  - extracts all links from the $url
> +  #  - extracts lines only with number and dots followed by a slash
> +  #  - removes trailing slash
> +  #  - sorts everything with semver in mind
> +  #  - picks up latest release
> +  version=`xidel --trace -s https://archive.mozilla.org/pub/firefox/releases --extract "//a" | \

blocker: this discovers the latest ff release, but the packages version identifies as a Zen release. there versions need to be updated seperately, firstly the Zen should be discovered and then read its required ff version from that releases `surfer.json` and update the hashes.

the script also references what seems to be an undefined `$url` on lines 49-50, which will fail with set -u? thee caller currently targets `zen-browser-unwrapped`.

in my opinion, we should omit the updater until it is functional. the updater in #578360 could serve as a good starting point, when adjusted for this PRs separetly pinned surfer.
