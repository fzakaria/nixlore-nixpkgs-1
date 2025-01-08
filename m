From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixi: 0.38.0 -> 0.39.5
Date: Wed, 08 Jan 2025 16:32:45 +0000
Message-ID: <372173.rc1907469125@nixpkgs.nixlore.dev>
In-Reply-To: <372173.rc1907446520@nixpkgs.nixlore.dev>
References: <372173@nixpkgs.nixlore.dev> <372173.rc1907446520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372173#discussion_r1907469125
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
> @@ -7,36 +7,28 @@
> [...]
> -    hash = "sha256-F15GDw6zolaa4IheKyJ9kdmdiLazUiDUhnUM8gH/hgk=";
> +    # TODO: when update to 0.39.6, update change rev to `tag = "v${version}";`
> +    # COMMIT: chore: make sure we only build one version of version-ranges
> +    # https://github.com/prefix-dev/pixi/commit/82fc219be3f5d1499922e89a5c458b7c154a7b8e
> +    # PARENT COMMIT: chore: version to 0.39.5 (#2840)
> +    # https://github.com/prefix-dev/pixi/commit/b60c2c47c5cebd857f0813fa565b7ffe53563b91
> +    rev = "82fc219be3f5d1499922e89a5c458b7c154a7b8e";
> +    hash = "sha256-c84HiGPkZ0ItXmtmS973EyNseAkDGsm94cw1F51eJZs=";

So, you have two choices here:
1. Use a commit more recent than the last version tag (0.39.5). In this case, set `rev = COMMIT_HASH` as you did, but also change the `version` attribute to `0.39.5-unstable-2025-mm-dd` where `0.39.5` is the last stable release and `2025-mm-dd` is the date of the commit you chose.
2. Use `fetchpatch` to only backport the necessary commit. In this case, you don't have to change the version.

Both solutions are fine. If 2. is possible, I would prefer it, but at this point, it's down to personal preference.
