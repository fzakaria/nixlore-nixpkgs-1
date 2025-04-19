From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Sat, 19 Apr 2025 13:09:16 +0000
Message-ID: <308028.c2816701320@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2816701320
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evilwombat, thank you for your findings! I've managed to fix pairing button on my Ubuntu machine thanks to your guide!

Have to reopen this issue, as I can't make this work on my NixOS machine.
I've tried this overlay:

```nix
final: prev: {
  xow_dongle-firmware = prev.xow_dongle-firmware.overrideAttrs (old: {
    version = "2015-12";
    src = prev.fetchurl {
      url =
        "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2015/12/20810867_1b8b44bdbdc6a6c60a224d3110c8360d95611b26.cab";
      sha256 = "sha256-OPBOIIqveu4W5rWIY8szL4IuAHPsjGQ4m6apR2/+5os=";
    };
  });
}
```

Resulting md5sum is different from manually extracted file.

What I'm missing here?
