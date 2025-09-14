From: "aleks-sidorenko" <aleks-sidorenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry 4 boot fails with rpi4 kernel, systemd-boot, UEFI
Date: Sun, 14 Sep 2025 21:42:09 +0000
Message-ID: <350689.c3289931641@nixpkgs.nixlore.dev>
In-Reply-To: <350689@nixpkgs.nixlore.dev>
References: <350689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350689#issuecomment-3289931641
X-GitHub-Login: aleks-sidorenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'v used  [pftf/RPi4](https://github.com/pftf/RPi4) with `kernelPackages = pkgs.linuxPackages_latest;` with `systemd` bootloader and it worked, however before I have tried with `nixos-hardware.raspberry-pi."4"`, which uses ` kernelPackages = lib.mkDefault pkgs.linuxKernel.packages.linux_rpi4;` it failed with same error message `EFI stub: Exiting boot services...`.
I'v just removed `nixos-hardware.raspberry-pi."4"` and defined rpi config from scratch, however maybe it will work with `nixos-hardware.raspberry-pi."4"`  if you just `kernelPackages = lib.mkForce pkgs.linuxPackages_latest;`
I will try to test that too
