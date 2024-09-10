From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switchres: init at 2.2.1
Date: Tue, 10 Sep 2024 15:37:13 +0000
Message-ID: <340709.c2341286758@nixpkgs.nixlore.dev>
In-Reply-To: <340709@nixpkgs.nixlore.dev>
References: <340709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340709#issuecomment-2341286758
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221
Xrandr, libdrm and SDL2 warnings are now gone and it says they are enabled when building. But still not working. I get this now:
```
[nix-shell:~]$ switchres 320 240 60 -i /home/damian/Emulation/test/switchres.ini
Switchres/SDL2: (sdl2_display): SDL2 video wasn't initialized
Switchres(v2.2.1) add display[0]
Switchres: display[0] options: monitor[generic_15] generation[on]
Switchres: Monitor range 15625.00-15750.00,49.50-65.00,2.000,4.700,8.000,0.064,0.192,1.024,0,0,192,288,448,576
XRANDR: <1> (xrandr_timing) creation (auto)
XRANDR: <1> (xrandr_timing) checking X availability (early stub)
XRANDR: <1> (xrandr_timing) [ERROR] missing X11_LIBRARY library
DRM/KMS: <1> (drmkms_timing) creation (auto)
DRM/KMS: <1> (init) loading DRM/KMS library
DRM/KMS: <1> (init) version 0.0.0 type nvidia-drm
DRM/KMS: <1> (init) card 0 connector 0 id 89 name DisplayPort-2 status 2 - modes 0
DRM/KMS: <1> (init) card 0 connector 1 id 93 name HDMI-A-1 status 1 - modes 26
DRM/KMS: <1> (init) card 0 connector 1 id 93 name HDMI-A-1 selected as primary output
DRM/KMS: <1> (init) [ERROR] no crtc found
DRM/KMS: <1> (init) card 0 connector 2 id 96 name DisplayPort-3 status 1 - modes 26
DRM/KMS: <1> (init) card 0 connector 2 id 96 name DisplayPort-3 selected as primary output
DRM/KMS: <1> (init) [ERROR] no crtc found
DRM/KMS: <1> (init) card 0 connector 3 id 100 name DisplayPort-4 status 1 - modes 16
DRM/KMS: <1> (init) card 0 connector 3 id 100 name DisplayPort-4 selected as primary output
DRM/KMS: <1> (init) [ERROR] no crtc found
DRM/KMS: <1> (init) card 0 connector 4 id 104 name Unknown2 status 2 - modes 0
DRM/KMS: <1> (init) version 3.57.0 type amdgpu
DRM/KMS: <1> (init) card 1 connector 0 id 45 name DisplayPort-1 status 2 - modes 0
DRM/KMS: <1> (init) card 1 connector 1 id 48 name DVI-I-1 status 1 - modes 1
DRM/KMS: <1> (init) card 1 connector 1 id 48 name DVI-I-1 selected as primary output
DRM/KMS: <1> (init) desktop mode name  crtc 41 fb 53 valid 1
DRM/KMS: <1> (init) looking for the DRM master
DRM/KMS: <1> (get_master_fd) Couldn't find a master FD, opening default /dev/dri/card1
DRM/KMS: <1> (get_master_fd) No way to get master rights!
DRM/KMS: <1> (init) [ERROR] limited DRM rights on this screen
DRM/KMS: <1> (init) [ERROR] no screen detected
Switchres: Calculating best video mode for 320x240@60.000000 orientation: normal
Switchres: could not find a video mode that meets your specs
DRM/KMS: <1> (set_timing) [ERROR] no screen detected
```
It erroring out on the ports from the Nvidia card makes sense since they aren't supposed to work with this but the `DVI-I-1` is the connector I'm targeting. Also, I think this is supposed to set it with xrandr not DRM/KMS or SDL2.
