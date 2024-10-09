From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 09 Oct 2024 22:28:56 +0000
Message-ID: <340722.rc1794313675@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1749921960@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1749921960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1794313675
X-GitHub-Login: nikstur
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

> Would it make sense to pull this into a separate service that creates a link to the closure so that we can reuse this elsewhere?

I think this would be my preferred solution. We could just mount it to `/run/next-system` or something similar.
