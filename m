From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Mon, 28 Apr 2025 16:04:58 +0000
Message-ID: <351699.rc2064005007@nixpkgs.nixlore.dev>
In-Reply-To: <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev> <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#discussion_r2064005007
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/interactive.nix b/nixos/modules/image/interactive.nix
> @@ -0,0 +1,95 @@
> [...]
> +        # Populate the ESP statically so that we can boot this image.
> +        contents =
> +          let
> +            efiArch = config.nixpkgs.hostPlatform.efiArch;
> +          in
> +          {
> +            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
> +            "/EFI/systemd/systemd-bootx64.efi".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";

```suggestion
            "/EFI/systemd/systemd-boot${efiArch}.efi".source = "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
```
