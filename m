From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: cannot set modified EDID binaries. "Requesting EDID firmware ... failed (err=-2)"
Date: Tue, 09 Jan 2024 13:12:21 +0000
Message-ID: <279739.c1883037489@nixpkgs.nixlore.dev>
In-Reply-To: <279739@nixpkgs.nixlore.dev>
References: <279739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279739#issuecomment-1883037489
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nazarewk I found something interesting! While the boot fails:

```
% journalctl -b0 | grep edid
Jan 09 14:10:13 desktop kernel: Command line: initrd=\efi\nixos\00grk6kdy8rmcsga2lpl070hfg7w2s4m-initrd-linux-6.6.8-initrd.efi init=/nix/store/pkaql82r8ga0iad8048mg4c1j9qhhxs6-nixos-system-desktop-24.05.20240109.dirty/init drm.edid_firmware=edid/msi1462.bin mitigations=auto split_lock_detect=off loglevel=4
Jan 09 14:10:13 desktop kernel: Kernel command line: initrd=\efi\nixos\00grk6kdy8rmcsga2lpl070hfg7w2s4m-initrd-linux-6.6.8-initrd.efi init=/nix/store/pkaql82r8ga0iad8048mg4c1j9qhhxs6-nixos-system-desktop-24.05.20240109.dirty/init drm.edid_firmware=edid/msi1462.bin mitigations=auto split_lock_detect=off loglevel=4
Jan 09 14:10:13 desktop kernel: amdgpu 0000:03:00.0: Direct firmware load for edid/msi1462.bin failed with error -2
Jan 09 14:10:13 desktop kernel: amdgpu 0000:03:00.0: [drm] *ERROR* [CONNECTOR:121:DP-2] Requesting EDID firmware "edid/msi1462.bin" failed (err=-2)
```

Disconnecting and reconnecting the display after boot has finished does apply the custom EDID file without logging to journalctl.
