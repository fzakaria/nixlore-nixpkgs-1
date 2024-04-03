From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: spring cleaning
Date: Wed, 03 Apr 2024 13:37:27 +0000
Message-ID: <300757.rc1549767033@nixpkgs.nixlore.dev>
In-Reply-To: <300757.rc1549763994@nixpkgs.nixlore.dev>
References: <300757@nixpkgs.nixlore.dev> <300757.rc1549763994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300757#discussion_r1549767033
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -186,7 +186,7 @@ let
>          NIX_EFI_VARS=$(readlink -f "''${NIX_EFI_VARS:-${config.system.name}-efi-vars.fd}")
>          # VM needs writable EFI vars
>          if ! test -e "$NIX_EFI_VARS"; then
> -        ${if cfg.useBootLoader then
> +        ${if cfg.useBootLoader && cfg.useDefaultFilesystems then

Because `systemImage` doesn't even eval with a `none` partition layout and an UEFI bootloader enabled.
