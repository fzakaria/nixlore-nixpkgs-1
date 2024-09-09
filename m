From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switchres: init at 2.2.1
Date: Mon, 09 Sep 2024 17:41:56 +0000
Message-ID: <340709.c2338708528@nixpkgs.nixlore.dev>
In-Reply-To: <340709@nixpkgs.nixlore.dev>
References: <340709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340709#issuecomment-2338708528
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to run this on my system and it's not working to actually set the generated modelines to an output:
```bash
[nix-shell:~]$ sudo switchres 320 240 60 -i /home/damian/Emulation/test/switchres.ini
[sudo] password for damian: 
Switchres(v2.2.1) add display[0]
Switchres: display[0] options: monitor[generic_15] generation[on]
Switchres: Monitor range 15625.00-15750.00,49.50-65.00,2.000,4.700,8.000,0.064,0.192,1.024,0,0,192,288,448,576
Switchres: Calculating best video mode for 320x240@60.000000 orientation: normal
Switchres: could not find a video mode that meets your specs
```
Things I tried:
- Adding `video` to `users.users.${userSettings.username}.extraGroups`. Didn't work.
- Tried changing the `display` option in `switchres.ini` to any of the listed formats and all options I could think of. Didn't work.
- I have a kernel patched with the 15Khz patches (https://github.com/D0023R/linux_kernel_15khz). As indicated by the readme there, I have added `video=VGA-1:640x480ieS` to `boot.kernelParams`. This does make the display work correctly with that resolution set on boot. (I am running in X11 btw).
- Running the command with and without sudo. Didn't work.


Manually adding the generated modeline from this:
```bash
[nix-shell:~]$ switchres 320 240 60 -i /home/damian/Emulation/test/switchres.ini -c
Switchres(v2.2.1) add display[0]
Switchres: display[0] options: monitor[generic_15] generation[on]
Switchres: Monitor range 15625.00-15750.00,49.50-65.00,2.000,4.700,8.000,0.064,0.192,1.024,0,0,192,288,448,576
Switchres: Calculating best video mode for 320x240@60.000000 orientation: normal

Switchres: (   0)x(   0)_(0=0.000000Hz)
   rng(0):  320 x 240_60.000000p 15.660000 [integ] scale(1.000, 1.000, 1.000) diff(0.000, 0.000, 0.000)

Switchres: normal (320x240@60.000000)->(320x240@60.000000)
   rng(0):  320 x 240_60.000000p 15.660000 [integ] scale(1.000, 1.000, 1.000) diff(0.000, 0.000, 0.000)
Switchres: Modeline "320x240_60 15.660000KHz 60.000000Hz" 6.514560 320 333 364 416 240 242 245 261   -hsync -vsync
Switchres: success adding mode dummy timing "320x240_60 15.660000KHz 60.000000Hz" 6.514560 320 333 364 416 240 242 245 261   -hsync -vsync
Switchres: success deleting mode dummy timing "320x240_60 15.660000KHz 60.000000Hz" 6.514560 320 333 364 416 240 242 245 261   -hsync -vsync
```

...with xrandr and setting the screen to it does work so I don't necessarily think it's a hardware fault or the kernel patch fault.

When switchres is building these lines come up which might be the reason:
```
Switchres needs xrandr. X support is disabled
Switchres needs libdrm >= 2.4.98. KMS support is disabled
Switchres needs SDL2 >= 2.0.16. SDL2 support is disabled
```
