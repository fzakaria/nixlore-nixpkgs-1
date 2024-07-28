From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.svgutils: drop nose dependency
Date: Sun, 28 Jul 2024 10:52:05 +0000
Message-ID: <330381.rc1694219962@nixpkgs.nixlore.dev>
In-Reply-To: <330381.patch.5f87ed081097@nixpkgs.nixlore.dev>
References: <330381@nixpkgs.nixlore.dev> <330381.patch.5f87ed081097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330381#discussion_r1694219962
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgutils/default.nix b/pkgs/development/python-modules/svgutils/default.nix
> @@ -25,13 +24,24 @@ buildPythonPackage rec {
> [...]
> -    nose
> +    # this first commit is required, as isort moved nose imports
> +    (fetchpatch2 {
> +      url = "https://github.com/btel/svg_utils/commit/48b078a729aeb6b1160142ab65157474c95a61b6.patch?full_index=1";
> +      hash = "sha256-9toOFfNkgGF3TvM340vYOTkuSEHBeiyBRSGqqobfiqI=";
> +    })
> +
> +    # migrate to pytest

The commit message says “migrate to nose”, you might want to fix that :) A link to the PR would be good here too so that people know this hasn’t been merged upstream yet.
