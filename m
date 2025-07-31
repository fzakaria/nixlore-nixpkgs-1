From: "nebulorum" <nebulorum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Thu, 31 Jul 2025 23:09:38 +0000
Message-ID: <370710.c3141597277@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3141597277
X-GitHub-Login: nebulorum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got most thing working, except auto ejecting. 

```
2025-08-01 00:51:54 ARM: ERROR: umount: /run/arm/dev/sr0: must be superuser to unmount.
eject: unmount of `/run/arm/dev/sr0' failed
```
After looking around if found this `/etc/udev/rules.d/50-automatic-ripping-machine.rules`:
```
ACTION=="change", KERNEL=="s[rg][0-9]*", RUN{program}+="/nix/store/ymmaa926pv3f3wlgpw9y1aygdvqi1m7j-syste
md-257.6/bin/systemd-mount --no-block --automount=yes --collect $devnode /run/arm$devnode", ENV{SYSTEMD_W
ANTS}+="arm@$kernel.service"
```
