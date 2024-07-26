From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Fri, 26 Jul 2024 15:53:01 +0000
Message-ID: <293017.rc1693287102@nixpkgs.nixlore.dev>
In-Reply-To: <293017.rc1693286367@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev> <293017.rc1693286367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#discussion_r1693287102
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
> @@ -3,13 +3,20 @@
> [...]
>    {
> -    options.hardware.tuxedo-keyboard = {
> +    imports = [
> +      (mkRenamedOptionModule [ "hardware" "tuxedo-keyboard" "enable" ] [ "hardware" "tuxedo-drivers" "enable" ])
> +    ];
> +
> +    options.hardware.tuxedo-drivers = {
>        enable = mkEnableOption (lib.mdDoc ''

(you can just remove it completely I think)
