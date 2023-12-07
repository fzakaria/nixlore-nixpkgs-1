From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-eeprom: 2023.01.11-138c0 -> 2023.10.30-2712
Date: Thu, 07 Dec 2023 03:03:30 +0000
Message-ID: <262105.rc1418253852@nixpkgs.nixlore.dev>
In-Reply-To: <262105.patch.243f28ac34e2@nixpkgs.nixlore.dev>
References: <262105@nixpkgs.nixlore.dev> <262105.patch.243f28ac34e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262105#discussion_r1418253852
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
> @@ -24,18 +24,18 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    '';
>  
>    fixupPhase = ''
>      patchShebangs $out/bin
>      for i in rpi-eeprom-update rpi-eeprom-config; do
>        wrapProgram $out/bin/$i \
> -        --set FIRMWARE_ROOT $out/share/rpi-eeprom \
> +        --set FIRMWARE_ROOT "$out/lib/firmware/raspberrypi/bootloader" \

```suggestion
        --set FIRMWARE_ROOT "$out/lib/firmware/raspberrypi" \
```

The target didn't seem to exist anyway. Unless this is intended to be a pattern/prefix, then i think referencing the parent dir is better?
