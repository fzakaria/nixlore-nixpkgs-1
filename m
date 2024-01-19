From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 19 Jan 2024 21:03:31 +0000
Message-ID: <280326.c1901111912@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1901111912
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got that wrong, you need `gsp=debug`

```nix
    boot.kernelParams = [
      "nouveau.config=NvGspRm=1"
      "nouveau.debug=info,VBIOS=info,gsp=debug"
    ];
```

```
[    7.015954] nouveau 0000:01:00.0: vgaarb: deactivate vga console
[    7.015981] nouveau 0000:01:00.0: NVIDIA AD102 (192000a1)
[    7.431836] nouveau 0000:01:00.0: gsp: firmware "nvidia/ad102/gsp/gsp-535.113.01.bin" loaded - 38061600 byte(s)
[    7.433865] nouveau 0000:01:00.0: gsp: firmware "nvidia/ad102/gsp/booter_load-535.113.01.bin" loaded - 55928 byte(s)
[    7.435061] nouveau 0000:01:00.0: gsp: firmware "nvidia/ad102/gsp/booter_unload-535.113.01.bin" loaded - 39800 byte(s)
[    7.436592] nouveau 0000:01:00.0: gsp: firmware "nvidia/ad102/gsp/bootloader-535.113.01.bin" loaded - 32876 byte(s)
[    7.518583] nouveau 0000:01:00.0: bios: version 95.02.3c.c0.0b
```

I don't recommend running with that set day to day, it logs constantly while doing anything graphical, but you can run it temporarily to confirm gsp firmware is loading.
