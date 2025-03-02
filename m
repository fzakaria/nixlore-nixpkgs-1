From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 15:09:42 +0000
Message-ID: <386368.rc1976650236@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1976650236
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,155 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = pkgs.stdenv.hostPlatform.isx86;
> +        message = "Limine can only be installed on x86 platforms";
> +      }
> +      {
> +        assertion = efi.canTouchEfiVariables;
> +        message = "Limine can only be installed on EFI platforms";

I'm fine with merging this without BIOS support *for now*, but it would be awesome to support it. `pkgs.limine` has the install command for BIOS and hybrid installations. It also has the enroll-config command which embeds the blake2b hash of the config file into the bootloader binary to make sure it isn't being tampered with - the bootloader EFI executable can then be verified by secure boot to get "secure boot" with limine.

Also, efi.canTouchEfiVariables is *not* a check for UEFI platforms, it should only affect whether EFI variables are modified during installation. It's entirely valid to install on a UEFI system without changing EFI variables (and configuring them manually)
