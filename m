From: "c0d3m0nky" <c0d3m0nky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Tue, 27 May 2025 17:43:05 +0000
Message-ID: <308028.c2913414869@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2913414869
X-GitHub-Login: c0d3m0nky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Sorry, it did work, needed to do a ```nixos-rebuild switch``` and a reboot instead of just ```nixos-rebuild test```

### Original
---

Not working for me, but not 100% sure I applied this right

```
> dmesg
[  +0.073671] mt76x2u 5-4:1.0: Direct firmware load for mt7662_rom_patch.bin failed with error -2
```

My config
```Nix
...
nixpkgs.overlays = [ 
    (final: prev: {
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
      })
  ]; 

hardware.xone.enable = true;
hardware.firmware = [ pkgs.xow_dongle-firmware-045e_02e6 ];
...
```
