From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Sun, 03 Mar 2024 18:06:43 +0000
Message-ID: <280501.rc1510342828@nixpkgs.nixlore.dev>
In-Reply-To: <280501.rc1507509028@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.rc1507509028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1510342828
X-GitHub-Login: OPNA2608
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

Added an assert so `tagPrefix` and `tagConverter` may not be passed together, and removed the usage of `tag_prefix` in the `tag_converter` case.
