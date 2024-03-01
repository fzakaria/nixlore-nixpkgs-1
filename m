From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 01 Mar 2024 13:45:02 +0000
Message-ID: <280326.c1973232010@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1973232010
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation the firmware is install and is in correct location, but the nouveau driver doesn't find it and complains that it's unavailable.

My full nixos config is available [here](https://code.cronyakatsuki.xyz/crony/nixos/src/commit/01eb2ddccc35c9cb4c6936d612db299594dfdd37/nixos/configuration.nix#L20)

> journalctl -b 0
```log
ožu 01 14:35:00 nixos kernel: nouveau: detected PR support, will not use DSM
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: NVIDIA TU117 (167000a1)
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: bios: version 90.17.4b.00.24
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: pmu: firmware unavailable
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: fb: 4096 MiB GDDR6
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp: mapping ASB fw
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr):ASB: patching sigs:2 size:16
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr):ASB: patch idx:0 src:00000130 dst:00003120
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr):ASB: resetting
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr):ASB: loading
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr): imem 0000fe00 <- 00000200 bytes at 00000000
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr): dmem 00000000 <- 00000054 bytes at 00000000
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr):ASB: booting
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr): mbox 00000000 00000000
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: gsp(acr):ASB: booted
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: DRM: VRAM: 4096 MiB
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: DRM: GART: 536870912 MiB
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: DRM: BIT table 'A' not found
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: DRM: BIT table 'L' not found
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: DRM: Pointer to TMDS table not found
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: DRM: DCB version 4.1
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: DRM: MM: using COPY for buffer copies
ožu 01 14:35:00 nixos kernel: [drm] Initialized nouveau 1.4.0 20120801 for 0000:01:00.0 on minor 0
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: [drm] No compatible format found
ožu 01 14:35:00 nixos kernel: nouveau 0000:01:00.0: [drm] Cannot find any crtc or sizes
```
![Screenshot_20240301_144000](https://github.com/NixOS/nixpkgs/assets/64900606/c8d82a44-8010-42f7-b916-770401bb7ec0)
