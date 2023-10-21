From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Sat, 21 Oct 2023 22:08:58 +0000
Message-ID: <261857.rc1367804228@nixpkgs.nixlore.dev>
In-Reply-To: <261857.patch.e23bd220600a@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev> <261857.patch.e23bd220600a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#discussion_r1367804228
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
> @@ -58,22 +58,23 @@
>          # when attempting to show low-voltage or overtemperature warnings.
>          avoid_warnings=1
>        '';
> -      in ''
> -        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)
> +      in pkgs.runCommand "sdFirmware" {} ''

Minor thing: I think it would be more clear to change the name argument for this derivation, maybe to `firmwarePartitionContents` as well or at least something that doesn't explicitly mention 'sd' anymore?
(this comment applies to the other images as well)
