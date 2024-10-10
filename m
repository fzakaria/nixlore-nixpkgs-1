From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild.sh: pass flags to nix-copy-closure whenever possible
Date: Thu, 10 Oct 2024 20:48:28 +0000
Message-ID: <341402.rc1796076717@nixpkgs.nixlore.dev>
In-Reply-To: <341402.rc1788628217@nixpkgs.nixlore.dev>
References: <341402@nixpkgs.nixlore.dev> <341402.rc1788628217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341402#discussion_r1796076717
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

Can you also update the manpage accordingly? There is no way to discover these flags otherwise except for reading the code.
