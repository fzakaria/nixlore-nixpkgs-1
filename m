From: "Fr0sty4" <Fr0sty4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB crashes
Date: Sun, 02 Nov 2025 00:04:17 +0000
Message-ID: <267915.c3476979654@nixpkgs.nixlore.dev>
In-Reply-To: <267915@nixpkgs.nixlore.dev>
References: <267915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267915#issuecomment-3476979654
X-GitHub-Login: Fr0sty4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone managed to get these modified scripts going under NixOS 25.11? Seems like a patch is failing to apply; using the modifications above I get:
```
patching file qt/OpenRGBFont.cpp
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file qt/OpenRGBFont.cpp.rej
error: Cannot build '/nix/store/kn5r3fkm2q17mi3qc7cf56yw2lkgm2fm-openrgb-0.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/kiicqs1906im5pq4dpx5v2qz38y1gcbf-openrgb-0.9
error: Cannot build '/nix/store/vzkxqsnl8cs68b9sqx0r56k5l6sjbxg4-hwdb.bin.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4vkmxpdvdf9j64snhxgwx28bsmhkkxl2-hwdb.bin
error: Cannot build '/nix/store/c37895n861sl5lpkhqhbmyq4l4a17nm1-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2zhbyx99yqds7rjqjainhyrinm6wpq39-system-path
error: Cannot build '/nix/store/1vlcl1m76v46n5h06r1010r2z8hx29py-udev-rules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6kza42wiafigcydbfia3xzfz7hwaqpri-udev-rules
error: Cannot build '/nix/store/nyq48w2f16b6vxn74krsxzww2bvasg9q-unit-openrgb.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gfskp30kz0jfkn3c07yzdva9zrq7129d-unit-openrgb.service
error: Cannot build '/nix/store/d96r123zdr33jp21wgpkiym47wr2zayx-nixos-system-matty-desktop-25.11pre887511.2fb006b87f04.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ml1i8kffjyxrqaabrm8spn6s8jvd6akk-nixos-system-matty-desktop-25.11pre887511.2fb006b87f04
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.

```
