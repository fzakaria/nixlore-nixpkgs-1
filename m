From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 12:26:08 +0000
Message-ID: <343252.rc1768508218@nixpkgs.nixlore.dev>
In-Reply-To: <343252.patch.56d038e17dfb@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.patch.56d038e17dfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768508218
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
> @@ -0,0 +1,135 @@
> [...]
> +            contents =
> +              let
> +                inherit (config.nixpkgs.hostPlatform) efiArch;
> +                systemdBoot = "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
> +              in
> +              {
> +                "/EFI/systemd/systemd-boot${efiArch}.efi".source = systemdBoot;
> +                "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source = systemdBoot;

If we booted to the UKI directly, this would probably save some lines here but also not test it in conjunction with systemd-boot. We have systemd-boot tests elsewhere, so I'd personally go for saving the lines here, but am fine with both.
