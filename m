From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Mon, 09 Sep 2024 09:31:19 +0000
Message-ID: <340722.rc1749921960@nixpkgs.nixlore.dev>
In-Reply-To: <340722.patch.24bf6e9cb897@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.patch.24bf6e9cb897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1749921960
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -74,20 +76,64 @@
> [...]
> +                  echo 'No init= parameter on the kernel command line' >&2
> +                  exit 1
> +                fi
> +
> +                # Resolve symlinks in the init parameter
> +                closure="$(chroot /sysroot ${lib.getExe' pkgs.coreutils "realpath"} "$closure")"
> +                # Assume the directory containing the init script is the closure.
> +                closure="$(dirname "$closure")"

This is basically the same exact logic as what we have for the activation service, where we find the path to `prepare-root` in the same way.
Maybe it would make sense to create a common service that does this once and makes the closure available in the initrd so that other units can use it?
