From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] U-Boot and firmware update
Date: Thu, 29 May 2025 07:02:06 +0000
Message-ID: <402768.c2918508469@nixpkgs.nixlore.dev>
In-Reply-To: <402768@nixpkgs.nixlore.dev>
References: <402768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402768#issuecomment-2918508469
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @RadxaYuntian, would it be possible to include the rpi1 cross-compile fix?
Either as
```nix
        patches = [
          ./0001-configs-rpi-allow-for-bigger-kernels.patch
          # Fix cross-compile for raspberryPi/raspberryPiZero
          (fetchpatch {
            url = "https://patchwork.ozlabs.org/series/454366/mbox/";
            hash = "sha256-n2TaQ/HOV588nAbd1ttJf3Knn2L5181VjEG5xDwjlT8=";
          })
        ] ++ extraPatches;
```
or
```nix
        postPatch = ''
          ...
          # Fix cross-compile for raspberryPi/raspberryPiZero
          substituteInPlace Makefile --replace-fail '"arm" "armv7"' '"arm" "armv5tel" "armv6l" "armv7"'
        '';
```

Thanks
