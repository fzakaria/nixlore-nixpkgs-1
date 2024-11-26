From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: Allow setting a password on cmdline for pxe boot
Date: Tue, 26 Nov 2024 12:59:29 +0000
Message-ID: <358722.c2500741351@nixpkgs.nixlore.dev>
In-Reply-To: <358722@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722#issuecomment-2500741351
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if you could add the new parameter to `boot.kernelParams` here:
> 
> https://github.com/NixOS/nixpkgs/blob/d4b1fcdbe64eedd4829db68b208ff0bf81e34b13/nixos/tests/boot.nix#L91

I'm not sure if that even works:

After adding `machine.succeed("cat /proc/cmdline; grep 'serial' /proc/cmdline")` to the test-script...

```
machine: must succeed: cat /proc/cmdline; grep 'serial' /proc/cmdline
machine: output: bzImage init=/nix/store/xskdcn0dpzslay1sz59gq8dmyjjdwh6g-nixos-system-nixos-25.05pre-git/init initrd=initrd console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 
```

(In other words: I have no clue how to fix that.)
