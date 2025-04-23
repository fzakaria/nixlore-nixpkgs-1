From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Wed, 23 Apr 2025 10:53:20 +0000
Message-ID: <351699.rc2055789073@nixpkgs.nixlore.dev>
In-Reply-To: <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev> <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#discussion_r2055789073
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/interactive.nix b/nixos/modules/image/interactive.nix
> @@ -0,0 +1,95 @@
> [...]
> +        contents =
> +          let
> +            efiArch = config.nixpkgs.hostPlatform.efiArch;
> +          in
> +          {
> +            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
> +            "/EFI/systemd/systemd-bootx64.efi".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
> +            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source = "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";

Me and Niklas are working on adding a `--root` flag to `systemd-boot-builder.py` and Lanzaboote. So that the boot loader install script can run in a derivation and set up the ESP for us.

This way we don't need to have an initial UKI for booting; and can reuse the logic from those scripts.
