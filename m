From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] git-filter-repo: fix broken --help option
Date: Sun, 17 Mar 2024 08:43:22 +0000
Message-ID: <288999.rc1527446264@nixpkgs.nixlore.dev>
In-Reply-To: <288999.rc1494332147@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev> <288999.rc1494332147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999#discussion_r1527446264
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
> @@ -13,10 +15,21 @@ buildPythonPackage rec {
> [...]
> +    })
> +    (fetchFromGitHub {
> +      name = "docs";
> +      owner = "newren";
> +      repo = pname;
> +      rev = "01ead411966a83dfcfb35f9d2e8a9f7f215eaa65";
> +      hash = "sha256-Z/3w3Rguo8sfuc/OQ25eFbMfiOHjxQqPY6S32zuvoY4=";
> +    })

I found that `nix-update` only updates versions specified as `src` attribute. It's not possible to upgrade `docs` attribute, which is our case.
I'll take a look at other projects and check how they upgrade their sources when they have multiple sources.
