From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Sat, 11 Oct 2025 15:50:01 +0000
Message-ID: <351699.rc2422973485@nixpkgs.nixlore.dev>
In-Reply-To: <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev> <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#discussion_r2422973485
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/interactive.nix b/nixos/modules/image/interactive.nix
> @@ -0,0 +1,95 @@
> [...]
> +    "/" = {
> +      device = "/dev/disk/by-partlabel/${rootPartitionLabel}";
> +      fsType = "ext4";
> +    };
> +  };
> +  # By not providing an entry in fileSystems for the ESP, systemd will
> +  # automount it to `/efi`.
> +  boot.loader.efi.efiSysMountPoint = "/efi";

This is incorrect:

> The ESP is mounted to /boot/ if that directory exists and is not used for XBOOTLDR, and otherwise to /efi/. Same as for /boot/, an automount unit is used. The mount point will be created if necessary.

https://www.freedesktop.org/software/systemd/man/latest/systemd-gpt-auto-generator.html

We should leave this `/boot`  *unless* there is an XBOOTLDR partition.

in which ESP will be mounted at `/efi` and contains the bootloader, and XBOOTLDR will be mounted under `/boot` and will contain the boot loader entries
