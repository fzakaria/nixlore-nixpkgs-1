From: "evilwombat" <evilwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Wed, 28 May 2025 00:00:31 +0000
Message-ID: <308028.c2914471243@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2914471243
X-GitHub-Login: evilwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like the wrong driver. The Xbox dongle uses the same WiFi chip
as some USB WiFi adapters, and it looks like your system is trying to use a
generic mediatek wireless driver instead of using xone.

On Tue, May 27, 2025, 1:43 PM Alberto ***@***.***> wrote:

> *c0d3m0nky* left a comment (NixOS/nixpkgs#308028)
> <https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2913414869>
>
> [ pkgs.xow_dongle-firmware-045e_02e6 ];
>
> Not working for me, but not 100% sure I applied this right
>
> > dmesg
> [  +0.073671] mt76x2u 5-4:1.0: Direct firmware load for mt7662_rom_patch.bin failed with error -2
>
> My config
>
> ...nixpkgs.overlays = [
>     (final: prev: {
>       xow_dongle-firmware-045e_02e6 = prev.xow_dongle-firmware.overrideAttrs
>         (old: rec {
>           version = "045e_02e6";
>           src = prev.fetchurl {
>             url =
>               "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2015/12/20810869_8ce2975a7fbaa06bcfb0d8762a6275a1cf7c1dd3.cab";
>             sha256 = "sha256-5jiKJ6dXVpIN5zryRo461V16/vWavDoLUICU4JHRnwg=";
>           };
>           unpackCmd = ''            cabextract -F FW_ACC_00U.bin ${src}          '';
>           installPhase = ''            install -Dm644 FW_ACC_00U.bin ${              placeholder "out"            }/lib/firmware/xow_dongle_045e_02e6.bin          '';
>         });
>       })
>   ];
>    hardware.firmware = [ pkgs.xow_dongle-firmware-045e_02e6 ];
> ...
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2913414869>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AARUYE7YPZPOQPAOFESTUF33ASP4FAVCNFSM6AAAAAB3FKLBJCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDSMJTGQYTIOBWHE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
