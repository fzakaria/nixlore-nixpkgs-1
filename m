From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Wed, 22 Jan 2025 08:55:14 +0000
Message-ID: <375551.rc1924937991@nixpkgs.nixlore.dev>
In-Reply-To: <375551.rc1924458110@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.rc1924458110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1924937991
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/hcloud/create-image.sh b/nixos/maintainers/scripts/hcloud/create-image.sh
> @@ -0,0 +1,35 @@
> [...]
> +        ;;
> +    *)
> +        echo >&2 "Unknown Hetzner architecture: ${hetzner_arch}"
> +        exit 64
> +        ;;
> +esac
> +
> +nix-build '<nixpkgs/nixos/lib/eval-config.nix>' \

Oops, I misinterpreted this comment as: relative path in https://github.com/NixOS/nixpkgs/blob/ad666bb4ea71d820c96bb7fcd511f1ba14bf90fa/nixos/modules/virtualisation/hcloud-image.nix#L26.

Do you think a relative path is better there as well, or should I revert that? Seems the configs in virtualisation are mixed on that aspect.
