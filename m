From: "teu5us" <teu5us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.trackpoint.sensitivity setting being ignored (but hardware.trackpoint.speed set correctly!)
Date: Sat, 12 Oct 2024 17:24:50 +0000
Message-ID: <299468.c2408633622@nixpkgs.nixlore.dev>
In-Reply-To: <299468@nixpkgs.nixlore.dev>
References: <299468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299468#issuecomment-2408633622
X-GitHub-Login: teu5us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that sensitivity get set from hwdb. Invoking `udevadm test /sys/class/input/event<n>` shows `POINTINGSTICK_SENSITIVITY=200`. I get my sensitivity=255 after boot on my T450s with the following in config:
```nix
services.udev.extraHwdb = ''
  evdev:name:TPPS/2 IBM TrackPoint:dmi:*:svnLENOVO:*:pvrThinkPadT450s:*
   POINTINGSTICK_SENSITIVITY=255
'';
```
