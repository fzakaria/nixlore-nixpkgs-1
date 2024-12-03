From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernelPackages: no sound with nixos 24.11 on RPi4 with Generalplus Technology Inc. USB Audio Device
Date: Tue, 03 Dec 2024 03:28:50 +0000
Message-ID: <361279.c2513471627@nixpkgs.nixlore.dev>
In-Reply-To: <361279@nixpkgs.nixlore.dev>
References: <361279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361279#issuecomment-2513471627
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curiously, aplay -L suggests that the default output is the USB device:

```console
[root@brian:~]# /nix/store/1wd1jlx3fsvpq1rcmkna5m1h05iqw07c-alsa-utils-1.2.12/bin/aplay -L
null
    Discard all samples (playback) or generate zero samples (capture)
default:CARD=Headphones
    bcm2835 Headphones, bcm2835 Headphones
    Default Audio Device
sysdefault:CARD=Headphones
    bcm2835 Headphones, bcm2835 Headphones
    Default Audio Device
default:CARD=Device
    USB Audio Device, USB Audio
    Default Audio Device
sysdefault:CARD=Device
    USB Audio Device, USB Audio
    Default Audio Device
front:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    Front output / input
surround21:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    2.1 Surround output to Front and Subwoofer speakers
surround40:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    4.0 Surround output to Front and Rear speakers
surround41:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    4.1 Surround output to Front, Rear and Subwoofer speakers
surround50:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    5.0 Surround output to Front, Center and Rear speakers
surround51:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    5.1 Surround output to Front, Center, Rear and Subwoofer speakers
surround71:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    7.1 Surround output to Front, Center, Side, Rear and Woofer speakers
iec958:CARD=Device,DEV=0
    USB Audio Device, USB Audio
    IEC958 (S/PDIF) Digital Audio Output
```

But the sound actually comes out on the internal RPI4 audio port:

```console
[root@brian:~]# /nix/store/1wd1jlx3fsvpq1rcmkna5m1h05iqw07c-alsa-utils-1.2.12/bin/aplay /home/robotica/sounds/default/start.wav
Playing WAVE '/home/robotica/sounds/default/start.wav' : Signed 16 bit Little Endian, Rate 44100 Hz, Stereo
```

This is weird.

Also:

```console
[root@brian:~]# /nix/store/1wd1jlx3fsvpq1rcmkna5m1h05iqw07c-alsa-utils-1.2.12/bin/aplay -l
**** List of PLAYBACK Hardware Devices ****
card 0: Headphones [bcm2835 Headphones], device 0: bcm2835 Headphones [bcm2835 Headphones]
  Subdevices: 8/8
  Subdevice #0: subdevice #0
  Subdevice #1: subdevice #1
  Subdevice #2: subdevice #2
  Subdevice #3: subdevice #3
  Subdevice #4: subdevice #4
  Subdevice #5: subdevice #5
  Subdevice #6: subdevice #6
  Subdevice #7: subdevice #7
card 1: Device [USB Audio Device], device 0: USB Audio [USB Audio]
  Subdevices: 1/1
  Subdevice #0: subdevice #0
```

Wonder if it is just a matter of it not using the "default" sound card by default.

OK, I think I resolved it for now. I probably just broke sound on mainline kernel though :-). Fix:

```nix
environment.etc."asound.conf".text = ''
    pcm.!default {
      type hw
      card Device
    }
    ctl.!default {
      type hw
      card Device
    }
  '';
```

It is a bit weird that the device labeled "default" isn't the default.

I think I can close this.
