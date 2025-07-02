From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Wed, 02 Jul 2025 10:55:18 +0000
Message-ID: <421460.rc2179753227@nixpkgs.nixlore.dev>
In-Reply-To: <421460.patch.f5f310b31ae7@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.patch.f5f310b31ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2179753227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/update.sh b/pkgs/by-name/we/wezterm/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +NIXPKGS_ROOT=$(git rev-parse --show-toplevel)
> +PACKAGE_NIX_ATTR_PATH="wezterm"
> +
> +# For wezterm, the version is 0-unstable-YYYY-MM-DD, so we need to get the commit date
> +# from the latest commit, not the release tag.
> +# We also need the latest commit SHA for the rev.
> +
> +LATEST_COMMIT_INFO=$(curl --location --silent "https://api.github.com/repos/$OWNER/$REPO/commits/HEAD")

That needs to take an optional GITHUB_TOKEN. Please look at other scripts for the exact syntax.
