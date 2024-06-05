From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Wed, 05 Jun 2024 05:24:10 +0000
Message-ID: <293017.rc1626973160@nixpkgs.nixlore.dev>
In-Reply-To: <293017.patch.6c9d023f984a@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev> <293017.patch.6c9d023f984a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#discussion_r1626973160
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
> @@ -3,13 +3,20 @@
> [...]
> -  tuxedo-keyboard = config.boot.kernelPackages.tuxedo-keyboard;
> +  cfg = config.hardware.tuxedo-drivers;
> +  tuxedo-drivers = config.boot.kernelPackages.tuxedo-drivers;
>  in
>    {
> -    options.hardware.tuxedo-keyboard = {
> +    imports = [
> +      (mkRenamedOptionModule [ "hardware" "tuxedo-keyboard" "enable" ] [ "hardware" "tuxedo-drivers" "enable" ])

issue: this breaks the tuxedo-rs module, which enables tuxedo-keyboard. It will have to be updated.
