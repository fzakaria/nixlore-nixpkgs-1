From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Tue, 28 Jan 2025 14:30:09 +0000
Message-ID: <292049.c2619164949@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-2619164949
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think `i2c-dev` part is needed, because it’s already included [here](https://github.com/NixOS/nixpkgs/blob/f469b91f014df0c8514229d39f1f6b8f7090c677/nixos/modules/hardware/i2c.nix#L30).

Yeah it would be nice if ZFS could stop using `systemd-udev-settle`, but I guess there might also be an issue with the udev rules provided by ddcutil, since they seem to cause the `udevadm settle` command to time out during boot for my setup.

But on the topic of this issue: It would be nice if it was a bit easier to get `ddcutil` to work correctly on NixOS. The [wiki page](https://wiki.nixos.org/wiki/Backlight#Via_ddcutil) does contain the correct advice at the end (just enable `hardware.i2c` and add `pkg.ddcutil`), but it also makes it look like further tinkering with kernel modules and udev rules is required.
