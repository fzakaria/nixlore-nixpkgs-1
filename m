From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.chart-studio: Remove nose dependency
Date: Fri, 26 Jul 2024 22:48:59 +0000
Message-ID: <330248.rc1693662519@nixpkgs.nixlore.dev>
In-Reply-To: <330248.patch.55e56b8e841a@nixpkgs.nixlore.dev>
References: <330248@nixpkgs.nixlore.dev> <330248.patch.55e56b8e841a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330248#discussion_r1693662519
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
> @@ -3,53 +3,57 @@
> [...]
>      owner = "plotly";
>      repo = "plotly.py";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-cEm0vLQ4PAVxvplqK+yayxLpNCvyfZtjZva0Bl2Sdfs=";
> +    # Get version by splitting the version by dashes and getting first element.
> +    # Should always be the x.x.x version number.
> +    rev = "refs/tags/v${lib.findFirst (v: v == v) version (lib.splitString "-" version)}";
> +    hash = "sha256-K1hEs00AGBCe2fgytyPNWqE5M0jU5ESTzynP55kc05Y=";

Given my requested `version` change, you can just inline the tag version directly here, or `let plotlyVersion = …;`, or even just use `plotly.version` (but I wouldn’t necessarily recommend that; moving `plotly` over to `fetchFromGitHub` and inheriting its entire `src` could work, though).
