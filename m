From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.chart-studio: Remove nose dependency
Date: Mon, 29 Jul 2024 05:01:58 +0000
Message-ID: <330248.rc1694554837@nixpkgs.nixlore.dev>
In-Reply-To: <330248.rc1693662519@nixpkgs.nixlore.dev>
References: <330248@nixpkgs.nixlore.dev> <330248.rc1693662519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330248#discussion_r1694554837
X-GitHub-Login: pyrox0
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

Tag hardcoded, we can revisit this when/if plotly gets moved to fetchFromGitHub
