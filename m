From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Tue, 28 Jan 2025 07:23:12 +0000
Message-ID: <292049.c2618103666@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-2618103666
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is `systemd-udev-settle`: that thing has been deprecated and discouraged for 15 years (seriously) precisely because it causes these useless delays in the boot. ZFS is the only project in Nixpkgs that refuses to deal with this: https://github.com/openzfs/zfs/issues/10891.

Anyway, you don't need the udev rules provided by ddcutil. This should be everything necessary:
```
hardware.i2c.enable = true;
boot.kernelModules = [ "i2c-dev" ];
environment.systemPackages = [ pkgs.ddcutil ];
```
