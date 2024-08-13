From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/azure: add Gen 2 VM, aarch64 and accelerated networking support
Date: Tue, 13 Aug 2024 02:57:02 +0000
Message-ID: <333508.rc1714601425@nixpkgs.nixlore.dev>
In-Reply-To: <333508.rc1714343200@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev> <333508.rc1714343200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508#discussion_r1714601425
X-GitHub-Login: codgician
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

Make sense. `boot.loader.timeout = 0;` exists before this change and I did not notice that since I've been testing with Gen 2 VM (with systemd-boot). I will create a v1 VM for further testing and delete this if we are able to access grub properly in console. Thanks!

Update: verified to be working.
