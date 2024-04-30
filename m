From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: Add missing passed-through options to man page and completion
Date: Tue, 30 Apr 2024 03:18:14 +0000
Message-ID: <305639.rc1584076137@nixpkgs.nixlore.dev>
In-Reply-To: <305639.patch.503e22af7854@nixpkgs.nixlore.dev>
References: <305639@nixpkgs.nixlore.dev> <305639.patch.503e22af7854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305639#discussion_r1584076137
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -81,7 +81,11 @@ while [ "$#" -gt 0 ]; do
> [...]
>          extraBuildFlags+=("$i" "$j")
>          ;;
> -      --accept-flake-config|-j*|--quiet|--print-build-logs|-L|--no-build-output|-Q| --show-trace|--keep-going|-k|--keep-failed|-K|--fallback|--refresh|--repair|--impure|--offline|--no-net)
> +      --accept-flake-config|-j*|--quiet|--print-build-logs|-L|--no-build-output|-Q| --show-trace|--keep-going|-k|--keep-failed|-K|--fallback|--refresh|--repair|--impure|--offline)
> +        extraBuildFlags+=("$i")
> +        ;;
> +      # Deprecated passed-through arguments
> +      --no-net) # To be removed when removed from Nix; --offline is the replacement

oh `offline` is the replacement. OK, makes sense.
