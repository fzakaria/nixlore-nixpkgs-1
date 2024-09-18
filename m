From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 18 Sep 2024 19:43:24 +0000
Message-ID: <324911.rc1765608095@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1765608095
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-boot-builder.sh b/nixos/modules/virtualisation/xen-boot-builder.sh
> @@ -0,0 +1,165 @@
> [...]
> +        ;;
> +esac
> +
> +# Get the current Xen generations and store them in an array. This will be used
> +# for displaying the diff later, if xenBootBuilder was called with `--report`.
> +# We also delete the current Xen entries here, as they'll be rebuilt later if
> +# the corresponding NixOS generation still exists.
> +mapfile -t preGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's/\/loader\/entries\/nixos/\/loader\/entries\/xen/g' | sed 's/^.*\/xen/xen/g' | sed 's/.conf$//g')

Nit: Would prefer any delimiter other than `/` here for readability, and the three `sed`s can be combined into one.
