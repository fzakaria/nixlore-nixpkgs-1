From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 14:04:26 +0000
Message-ID: <413657.rc2132264986@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132264986
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/update.sh b/pkgs/by-name/ex/expo-orbit/update.sh
> @@ -0,0 +1,34 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused gawk jq nix-prefetch
> +
> +set -euo pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"

Update scripts in Nixpkgs can be assumed to be running in the repository's root directory when run properly via e.g. `nix-shell maintainers/scripts/update.nix --argstr package expo-orbit`, so instead `NIX_DRV` here should always be specified as `pkgs/by-name/ex/expo-orbit/package.nix`
