From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild.sh: pass flags to nix-copy-closure whenever possible
Date: Sat, 05 Oct 2024 15:09:53 +0000
Message-ID: <341402.rc1788628217@nixpkgs.nixlore.dev>
In-Reply-To: <341402.patch.617a1a6e5778@nixpkgs.nixlore.dev>
References: <341402@nixpkgs.nixlore.dev> <341402.patch.617a1a6e5778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341402#discussion_r1788628217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -102,21 +102,32 @@ while [ "$#" -gt 0 ]; do
> [...]
> +        j="$1"; shift 1
> +        extraBuildFlags+=("$i" "$j")
> +        copyFlags+=("$i" "$j")
> +        ;;
> +      --accept-flake-config|-j*|--quiet|--print-build-logs|-L|--no-build-output|-Q|--show-trace|--refresh|--impure|--offline|--no-net)
> +        extraBuildFlags+=("$i")
> +        ;;
> +      --keep-going|-k|--keep-failed|-K|--fallback|--repair)

I don't quite understand the criteria, when things are added to copyFlags. i.e. when a machine is already build, what does --keep-going change?
