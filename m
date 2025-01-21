From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Tue, 21 Jan 2025 22:47:30 +0000
Message-ID: <375551.rc1924458110@nixpkgs.nixlore.dev>
In-Reply-To: <375551.patch.2c5cf237ffc3@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.patch.2c5cf237ffc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1924458110
X-GitHub-Login: SuperSandro2000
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

We should use a relative path here so that it works without channels
