From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-eeprom: 2023.01.11-138c0 -> 2023.10.30-2712
Date: Thu, 07 Dec 2023 07:55:43 +0000
Message-ID: <262105.rc1418520308@nixpkgs.nixlore.dev>
In-Reply-To: <262105.rc1418253402@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev> <262105.rc1418253402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105#discussion_r1418520308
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

This was intended to exclude the file [release-notes.md](https://github.com/raspberrypi/rpi-eeprom/blob/v2023.10.30-2712/firmware-2711/release-notes.md) but I guess it's fine to copy it as well.
