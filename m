From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Tue, 29 Oct 2024 22:29:14 +0000
Message-ID: <351699.rc1821605925@nixpkgs.nixlore.dev>
In-Reply-To: <351699.rc1821010873@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev> <351699.rc1821010873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#discussion_r1821605925
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/interactive.nix b/nixos/modules/image/interactive.nix
> @@ -0,0 +1,95 @@
> [...]
> +            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
> +            "/EFI/systemd/systemd-bootx64.efi".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
> +            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source = "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
> +          };
> +        repartConfig = {
> +          Type = "esp";
> +          Format = "vfat";
> +          SizeMinBytes = if config.nixpkgs.hostPlatform.isx86_64 then "64M" else "96M";

Maybe this module should be a "mixin"  in that it only sets `partitions.esp.contents`. Similarly how the verity one works? Then it becomes a concern of the caller? idk
