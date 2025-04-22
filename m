From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Tue, 22 Apr 2025 09:14:38 +0000
Message-ID: <308028.c2820688393@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2820688393
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally managed to get this working.
For some reason, `unpackCmd` was referring to original `src`, instead of `finalAttrs`. This resulted in same `src` used as in the original package.

I had to set it up as an additional firmware package, as this would overwise break compatibility of previously working dongles.


Overlay:
```nix
final: prev: {
  xow_dongle-firmware-045e_02e6 = prev.xow_dongle-firmware.overrideAttrs
    (old: rec {
      version = "045e_02e6";
      src = prev.fetchurl {
        url =
          "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2015/12/20810869_8ce2975a7fbaa06bcfb0d8762a6275a1cf7c1dd3.cab";
        sha256 = "sha256-5jiKJ6dXVpIN5zryRo461V16/vWavDoLUICU4JHRnwg=";
      };
      unpackCmd = ''
        cabextract -F FW_ACC_00U.bin ${src}
      '';
      installPhase = ''
        install -Dm644 FW_ACC_00U.bin ${
          placeholder "out"
        }/lib/firmware/xow_dongle_045e_02e6.bin
      '';
    });
}
```

NixOS options:
```nix
  hardware = {
    xone.enable = true;
    firmware = [ pkgs.xow_dongle-firmware-045e_02e6 ];
  };
```

I think this needs to be addressed in nixpkgs as separate package and as additional dependency for xone hardware option. We need additional firmware package, as proper xbox one dongles are not operational with `045e_02e6` firmware.
