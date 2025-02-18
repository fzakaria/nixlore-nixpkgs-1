From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Tue, 18 Feb 2025 03:07:58 +0000
Message-ID: <378845.c2664504787@nixpkgs.nixlore.dev>
In-Reply-To: <378845@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-2664504787
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that adding that to my library path allowed the app to run, I had a look at the extracted AppImage and it does provide some libraries but running ldd on it produces the following which id say means these need to be added.
```
/nix/store/y3vmpva5fdm3f9i1m8gyviw02f4h00d7-lycheeSlicer-7.2.0-extracted🔒
❯ ldd lycheeslicer
        linux-vdso.so.1 (0x00007ffd06dab000)
        libffmpeg.so => /nix/store/y3vmpva5fdm3f9i1m8gyviw02f4h00d7-lycheeSlicer-7.2.0-extracted/./libffmpeg.so (0x00007f85c5e3e000)
        libdl.so.2 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libdl.so.2 (0x00007f85c5e39000)
        libpthread.so.0 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libpthread.so.0 (0x00007f85c5e34000)
        librt.so.1 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/librt.so.1 (0x00007f85c5e2f000)
        libgobject-2.0.so.0 => not found
        libglib-2.0.so.0 => not found
        libxshmfence.so.1 => /nix/store/r9qfgjph52h512aclh1d25mps2mmd6jf-libxshmfence-1.3.3/lib/libxshmfence.so.1 (0x00007f85c5e28000)
        libgio-2.0.so.0 => not found
        libnss3.so => not found
        libnssutil3.so => not found
        libsmime3.so => not found
        libnspr4.so => not found
        libatk-1.0.so.0 => not found
        libatk-bridge-2.0.so.0 => not found
        libdbus-1.so.3 => not found
        libdrm.so.2 => not found
        libgdk_pixbuf-2.0.so.0 => not found
        libgtk-3.so.0 => not found
        libgdk-3.so.0 => not found
        libpango-1.0.so.0 => not found
        libcairo.so.2 => not found
        libm.so.6 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libm.so.6 (0x00007f85c5d39000)
        libX11.so.6 => not found
        libXcomposite.so.1 => not found
        libXdamage.so.1 => not found
        libXext.so.6 => not found
        libXfixes.so.3 => not found
        libXrandr.so.2 => not found
        libexpat.so.1 => not found
        libxcb.so.1 => not found
        libxkbcommon.so.0 => not found
        libgbm.so.1 => not found
        libasound.so.2 => not found
        libcups.so.2 => not found
        libatspi.so.0 => not found
        libgcc_s.so.1 => /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 (0x00007f85c5d05000)
        libc.so.6 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib/libc.so.6 (0x00007f85c5b00000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/81mi7m3k3wsiz9rrrg636sx21psj20hc-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f85ce6c5000)
```

Looks like its an electron based application, the included libraries I'm guessing used directly by electron are `libEGL.so libGLESv2.so libffmpeg.so libvk_switftshader.so libvulkan.so.1`, and then inside the usr/lib directory are: `libXss.so.1  libXtst.so.6  libappindicator.so.1  libgconf-2.so.4  libindicator.so.7  libnotify.so.4`.

I've also discovered that its running an extremely old version of electron (v12) which isn't fun but explains why its using xwayland.

Also worth noting, that I can't actually test anything inside the app since I don't have a printer and was just doing some shopping around and found this PR.
