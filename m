From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Tue, 22 Apr 2025 07:53:57 +0000
Message-ID: <308028.c2820479358@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2820479358
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated overlay installPhase:
```nix
final: prev: {
  xow_dongle-firmware = prev.xow_dongle-firmware.overrideAttrs (old: {
    version = "2015-12";
    src = prev.fetchurl {
      url =
        "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2015/12/20810867_1b8b44bdbdc6a6c60a224d3110c8360d95611b26.cab";
      sha256 = "sha256-OPBOIIqveu4W5rWIY8szL4IuAHPsjGQ4m6apR2/+5os=";
    };
    installPhase = ''
      install -Dm644 FW_ACC_00U.bin ${
        placeholder "out"
      }/lib/firmware/xow_dongle_045e_02e6.bin
    '';
  });
}

```
Now the firmware load error is gone, but the pairing button is still non-functional. 

However, when I manually place firmware files into `/lib/firmware/` according to [xone firmware download script](https://github.com/dlundqvist/xone/blob/ffe1251c7c518574bf409f7e915fab8c532544c0/install/firmware.sh), it works as expected.

Dear `xone` package maintainers, could you please assist?
@rhysmdnz 
@fxzzi
