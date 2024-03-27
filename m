From: "lowercasename" <lowercasename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.trackpoint.sensitivity setting being ignored (but hardware.trackpoint.speed set correctly!)
Date: Wed, 27 Mar 2024 15:35:23 +0000
Message-ID: <299468.c2023081516@nixpkgs.nixlore.dev>
In-Reply-To: <299468@nixpkgs.nixlore.dev>
References: <299468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299468#issuecomment-2023081516
X-GitHub-Login: lowercasename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of an update: I uncommented my rules and ran `nixos-rebuild switch`:

```
building Nix...
building the system configuration...
these 3 derivations will be built:
  /nix/store/62rbzslp455f3awllxclbp1973bwswpq-system-units.drv
  /nix/store/f5qciizlrj9sa3ly5ni8c3kkv1awqgf0-etc.drv
  /nix/store/q8dmpspjl2273z038gp5kyk1flb90i6z-nixos-system-chortik-24.05pre601756.44d0940ea560.drv
building '/nix/store/62rbzslp455f3awllxclbp1973bwswpq-system-units.drv'...
building '/nix/store/f5qciizlrj9sa3ly5ni8c3kkv1awqgf0-etc.drv'...
building '/nix/store/q8dmpspjl2273z038gp5kyk1flb90i6z-nixos-system-chortik-24.05pre601756.44d0940ea560.drv'...
updating GRUB 2 menu...
stopping the following units: systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service
activating the configuration...
setting up /etc...
reloading user units for username...
restarting sysinit-reactivation.target
starting the following units: systemd-udevd-control.socket, systemd-udevd-kernel.socket
the following new units were started: trackpoint.service
```

...and both sensitivity and speed are now set for my trackpoint, without restarting. I wonder if sensitivity is set to 200 at some stage during startup, but _after_ NixOS's udev rule kicks in?
