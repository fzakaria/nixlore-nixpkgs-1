From: "MrMonotone" <MrMonotone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sun, 03 Mar 2024 14:06:57 +0000
Message-ID: <279789.c1975175502@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-1975175502
X-GitHub-Login: MrMonotone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get this merged?
> 
> I've been using it since the inception without problems.

I have had several issues. I am able to get to a desktop by plugging and unplugging my screen sometimes? Only can get to desktop with nomodeset usually. Perhaps the other option is working well? How do you use it?

config
```
  # Fix display
  hardware.display.edid.linuxhw = { PG278Q_2014 = [ "PG278Q" "2014" ]; };
  hardware.display.edid.modelines."PG278Q_60" = "   241.50   2560 2608 2640 2720   1440 1443 1448 1481   -hsync +vsync";
  hardware.display.edid.modelines."PG278Q_120" = "  497.75   2560 2608 2640 2720   1440 1443 1448 1525   +hsync -vsync";
  hardware.display.outputs."DP-1".edid = "PG278Q_60.bin";
  hardware.display.outputs."DP-1".mode = "e";
  ```
EDIT: this was after I patched the broken script


logs repeatedly pumping out:
```
Mar 03 05:31:57 nixos kernel: [drm] Initialized nouveau 1.4.0 20120801 for 0000:26:00.0 on minor 0
Mar 03 05:31:57 nixos kernel: nouveau 0000:26:00.0: Direct firmware load for edid/PG278Q_60.bin failed with error -2
Mar 03 05:31:57 nixos kernel: nouveau 0000:26:00.0: [drm] *ERROR* [CONNECTOR:43:DP-1] Requesting EDID firmware "edid/PG278Q_60.bin" failed (err=-2)
Mar 03 05:31:57 nixos kernel: nouveau 0000:26:00.0: [drm] Cannot find any crtc or sizes
```
