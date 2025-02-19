From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Wed, 19 Feb 2025 05:22:10 +0000
Message-ID: <352399.rc1960970302@nixpkgs.nixlore.dev>
In-Reply-To: <352399.rc1929588318@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev> <352399.rc1929588318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#discussion_r1960970302
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -137,6 +155,14 @@ let
> [...]
> +        ''
> +        + ''
> +          echo 'Supported Kernel versions:'
> +          grep '^Linux-' META
> +          echo 'Checking kernelMinSupportedMajorMinor is correct...'
> +          grep --quiet '^Linux-Minimum: *${lib.escapeRegex kernelMinSupportedMajorMinor}$' META
> +          echo 'Checking kernelMaxSupportedMajorMinor is correct...'
> +          grep --quiet '^Linux-Maximum: *${lib.escapeRegex kernelMaxSupportedMajorMinor}$' META

Changing MaxBuildable won’t change MaxSupported, so MaxSupported should still match what is in META. Setting MaxBuildable only means we maybe don’t set `meta.broken = true` even though it is unsupported.
