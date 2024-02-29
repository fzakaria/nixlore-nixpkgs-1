From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Thu, 29 Feb 2024 12:35:56 +0000
Message-ID: <280501.rc1507509028@nixpkgs.nixlore.dev>
In-Reply-To: <280501.patch.c4019f81b741@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.patch.c4019f81b741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1507509028
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -78,27 +88,51 @@ let
> [...]
> -          last_tag="''${last_tag#$tag_prefix}"
> +            echo "Stripping prefix '$tag_prefix' from tag '$last_tag'"
> +            last_tag="''${last_tag#$tag_prefix}"
> +        fi
> +        if [[ -n "$tag_converter" ]]; then
> +            echo "Running '$last_tag' through: $tag_converter"
> +            last_tag="$(echo ''${last_tag#$tag_prefix} | ''${tag_converter})"
> +        fi

I find it a bit unintuitive that if both `tag_prefix` and `tag_converter` are provided, that we run them serially.

I think we should have an assert that at most one of these are used.
