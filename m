From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Sat, 18 Jul 2026 17:57:16 +0000
Message-ID: <351699.rc3608881759@nixpkgs.nixlore.dev>
In-Reply-To: <351699.rc2055789073@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev> <351699.rc2055789073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#discussion_r3608881759
X-GitHub-Login: nikstur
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

This already works for Lanzaboote and is used extensively in our test suite.
