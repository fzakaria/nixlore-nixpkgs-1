From: "Sh3Rm4n" <Sh3Rm4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litra: init at 2.3.1
Date: Sun, 27 Jul 2025 13:55:04 +0000
Message-ID: <408988.rc2233996705@nixpkgs.nixlore.dev>
In-Reply-To: <408988.rc2104167545@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev> <408988.rc2104167545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988#discussion_r2233996705
X-GitHub-Login: Sh3Rm4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/litra-autotoggle.nix b/nixos/modules/services/hardware/litra-autotoggle.nix
> @@ -0,0 +1,73 @@
> [...]
> +  natural = with lib.types; addCheck int (x: x >= 0);
> +in
> +{
> +  options = {
> +    services.litra-autotoggle = {
> +      enable = lib.mkEnableOption "Automatically turn your Logitech Litra device on when your webcam turns on, and off when your webcam turns off";
> +
> +      serialNumber = lib.mkOption {

No it's not. The serial-number is optional. If set only the litra device with this serial number will be controlled, otherwise all litra found devices will be controlled.
