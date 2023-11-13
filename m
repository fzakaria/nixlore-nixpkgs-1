From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Mon, 13 Nov 2023 00:43:46 +0000
Message-ID: <266937.rc1390523799@nixpkgs.nixlore.dev>
In-Reply-To: <266937.patch.81cb1011bd3f@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev> <266937.patch.81cb1011bd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#discussion_r1390523799
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh b/pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/fetch-latest-version-of-channel.sh
> @@ -0,0 +1,9 @@
> [...]
> +echo "Fetching latest version of channel $channel"
> +# This is probably the easiest way to get Nix to output the path to a downloaded channel!
> +nixpkgs=$(nix-instantiate --find-file nixpkgs -I nixpkgs=channel:"$channel")
> +# This file only exists in channels
> +toolingBinariesSha=$(<"$nixpkgs"/.git-revision)
> +echo "Channel $channel is at revision $toolingBinariesSha"
> +echo "nixpkgs=$nixpkgs" >> "$GITHUB_ENV"
> +echo "toolingBinariesSha=$toolingbinariesSha" >> "$GITHUB_ENV"

You can remove all `GITHUB_ENV` assignments if we only have a single step and script.
