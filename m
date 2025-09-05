From: "spearman" <spearman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.trackpoint.sensitivity setting being ignored (but hardware.trackpoint.speed set correctly!)
Date: Fri, 05 Sep 2025 15:08:46 +0000
Message-ID: <299468.c3258703275@nixpkgs.nixlore.dev>
In-Reply-To: <299468@nixpkgs.nixlore.dev>
References: <299468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299468#issuecomment-3258703275
X-GitHub-Login: spearman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos trackpoint configuration doesn't seem to have any observable effect on P14s Gen 1
```
  hardware.trackpoint = {                                                                
    enable = true;                                                                       
    device = "TPPS/2 Elan TrackPoint";                                                   
    speed = 255;                                                                         
    sensitivity = 255;                                                                   
  };
```
There is a `sensitivity` file:
```
cat /sys/devices/pci0000:00/0000:00:1f.4/i2c-0/0-002c/rmi4-00/rmi4-00.fn03/serio2/sensitivity
255
```
But there is no `speed` file in that directory. Setting sensitivity from 16 to 255 doesn't result in any observable difference in sentivitity.

libinput does seem to have some configuration related to Acceleration:
```
$ xinput list-props "TPPS/2 Elan TrackPoint"
        ...
	libinput Accel Speed (361):	1.000000
	libinput Accel Speed Default (362):	0.000000
	libinput Accel Profiles Available (363):	1, 1, 1
	libinput Accel Profile Enabled (364):	1, 0, 0
	libinput Accel Profile Enabled Default (365):	1, 0, 0
	libinput Accel Custom Fallback Points (366):	<no items>
	libinput Accel Custom Fallback Step (367):	0.000000
	libinput Accel Custom Motion Points (368):	<no items>
	libinput Accel Custom Motion Step (369):	0.000000
```
And setting Accep Speed to a max of 1.0 from a default of 0.0 does seem to increase the pointer acceleration.

`libinput` shows names for the "profiles" although the order seems to be different:
```
$ sudo libinput list-devices
...
Accel profiles:   flat *adaptive custom
```
Setting `xinput --set-prop "TPPS/2 Elan TrackPoint" "libinput Accel Profile Enabled" 0 1 0` seems to be the "flat" profile.
Although libinput still shows "adaptive" as the selected profile: `
```
Accel profiles:   flat *adaptive custom
```
Setting `services.libinput.enable = false;` in `configuration.nix` now shows a different set of properties with xinput:
```
	Device Accel Profile (343):	0
	Device Accel Constant Deceleration (344):	1.000000
	Device Accel Adaptive Deceleration (345):	1.000000
	Device Accel Velocity Scaling (346):	10.000000
```
and also I needed to explicitly set `hardware.trackpoint.emulateWheel = true;` and reboot to get scrolling to work with the middle button.

The nixos `hardware.trackpoint.speed/sensitivity` configs still don't have an effect that I can tell. Setting profile `2` and Velocity Scaling to `50.0` is a good setting for me, but it resets after restarting.

I'm not sure the right way to configure this permanently. I created a `.xinitrc` file in my home directory containing the `xinput --set-prop` commands but it doesn't seem to get executed at startup.

Edit: looks like setting in `services.xserver.displayManager.sessionCommands` works:
```
  services.xserver.displayManager.sessionCommands = ''                                                   
    ${pkgs.xorg.xinput}/bin/xinput --set-prop "TPPS/2 Elan TrackPoint" "Device Accel Profile" 2
    ${pkgs.xorg.xinput}/bin/xinput --set-prop "TPPS/2 Elan TrackPoint" "Device Accel Velocity Scaling" 50.0
  '';
```
