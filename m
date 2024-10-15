From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild.sh: pass flags to nix-copy-closure whenever possible
Date: Tue, 15 Oct 2024 21:01:19 +0000
Message-ID: <341402.rc1802004469@nixpkgs.nixlore.dev>
In-Reply-To: <341402.patch.617a1a6e5778@nixpkgs.nixlore.dev>
References: <341402@nixpkgs.nixlore.dev> <341402.patch.617a1a6e5778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341402#discussion_r1802004469
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -102,21 +102,32 @@ while [ "$#" -gt 0 ]; do
> [...]
>          ;;
> -      -I|--max-jobs|-j|--cores|--builders|--log-format)
> +      --builders)
>          j="$1"; shift 1
>          extraBuildFlags+=("$i" "$j")
>          ;;
> -      --accept-flake-config|-j*|--quiet|--print-build-logs|-L|--no-build-output|-Q| --show-trace|--keep-going|-k|--keep-failed|-K|--fallback|--refresh|--repair|--impure|--offline|--no-net)
> +      --I|--max-jobs|-j|--cores|--log-format)

You broke `-I` by changing it to `--I`.

- #348886
