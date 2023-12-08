From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-eeprom: 2023.01.11-138c0 -> 2023.10.30-2712
Date: Fri, 08 Dec 2023 11:40:13 +0000
Message-ID: <262105.rc1420322021@nixpkgs.nixlore.dev>
In-Reply-To: <262105.rc1418253402@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev> <262105.rc1418253402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105#discussion_r1420322021
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
> @@ -24,18 +24,18 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    mkdir -p "$out/bin" "$out/lib/firmware/raspberrypi/bootloader-"{2711,2712}
>  
> -    cp rpi-eeprom-config rpi-eeprom-update rpi-eeprom-digest $out/bin
> -    cp -r firmware/{beta,critical,old,stable} $out/share/rpi-eeprom
> -    cp -P firmware/default firmware/latest $out/share/rpi-eeprom
> +    cp rpi-eeprom-config rpi-eeprom-update rpi-eeprom-digest "$out/bin"
> +    cp -rP firmware-2711/{beta,critical,default,latest,stable,old} "$out/lib/firmware/raspberrypi/bootloader-2711"
> +    cp -rP firmware-2712/{beta,critical,default,latest,stable}     "$out/lib/firmware/raspberrypi/bootloader-2712"

I had to adapt the suggestion very slightly but then it works. Thanks!
