From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ddcci-driver
Date: Thu, 09 May 2024 10:17:32 +0000
Message-ID: <297312.c2102378983@nixpkgs.nixlore.dev>
In-Reply-To: <297312@nixpkgs.nixlore.dev>
References: <297312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297312#issuecomment-2102378983
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the patch by @sweenu, and it compiles, however it doesn't really work as intended. I can most likely rule out, that my configuration has a problem because the same configuration worked on older kernel versions.

Unfortunately, it seems to not add devices to `/sys/bus/ddcci/devices` or `/sys/class/backlight` where they should be.
A manual workaround that I can confirm to work would be to call something this as root:
```cmd
echo ddcci 0x37 >| /sys/bus/i2c/devices/< Name of ic2-device to add >/new_device
```
This can probably be automated with a systemd-service executing at the right time.
My experience in working with kernel modules is low, so the only additional insights I can give are those boring Kernel logs:
```cmd
> journalctl -k | grep -E 'ddcci|i2c'
May 09 11:47:10 homestation kernel: ddcci: loading out-of-tree module taints kernel.
May 09 11:47:10 homestation kernel: i2c_dev: i2c /dev entries driver
```
