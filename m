From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/azure: add Gen 2 VM, aarch64 and accelerated networking support
Date: Fri, 30 Aug 2024 08:30:54 +0000
Message-ID: <333508.rc1738203696@nixpkgs.nixlore.dev>
In-Reply-To: <333508.rc1714343200@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev> <333508.rc1714343200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508#discussion_r1738203696
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
> @@ -1,67 +1,88 @@
> [...]
> +
> +    # Generate a GRUB menu.
> +    boot.loader.grub.device = "/dev/sda";
> +    boot.loader.timeout = 0;
> +
> +    boot.growPartition = true;
> +
> +    # Don't put old configurations in the GRUB menu.  The user has no

Thanks for having tested this with a gen v1, I wonder if there is a way to access systemd-boot's generation for gen2 during boot, I haven't seen any documentation about that, I believe most Azure images are using GRUB for gen v1 or v2.
