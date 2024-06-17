From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-rpi: 6.1.63-stable_20231123 -> 6.6.31-stable_20240529; raspberrypifw: stable_20231123 -> 1.20240529; raspberrypiWirelessFirmware: unstable-2023-11-15 -> unstable-2024-02-26
Date: Mon, 17 Jun 2024 18:06:13 +0000
Message-ID: <292880.rc1643207651@nixpkgs.nixlore.dev>
In-Reply-To: <292880.rc1641871251@nixpkgs.nixlore.dev>
References: <292880@nixpkgs.nixlore.dev> <292880.rc1641871251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292880#discussion_r1643207651
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
> @@ -24,32 +24,31 @@ lib.overrideDerivation (buildLinux (args // {
> [...]
>    kernelPatches = (args.kernelPatches or []) ++ [
> -    # Fix "WARNING: unmet direct dependencies detected for MFD_RP1", and
> -    # subsequent build failure.
> -    # https://github.com/NixOS/nixpkgs/pull/268280#issuecomment-1911839809
> -    # https://github.com/raspberrypi/linux/pull/5900
>      {
> -      name = "drm-rp1-depends-on-instead-of-select-MFD_RP1.patch";
> +      name = "gpio-pwm_-_pwm_apply_might_sleep.patch";

Both 2 patches come together and is part of the same PR. Should I explicitly say so in the comment?
