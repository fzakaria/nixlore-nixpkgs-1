From: "bnuy1" <bnuy1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_6_14: Qalcomm wifi hardware not detected
Date: Mon, 26 Jan 2026 00:39:47 +0000
Message-ID: <414607.c3797484419@nixpkgs.nixlore.dev>
In-Reply-To: <414607@nixpkgs.nixlore.dev>
References: <414607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414607#issuecomment-3797484419
X-GitHub-Login: bnuy1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to this thread: This is a driver/Kernal interaction issue.

The current fix is to load the proprietary Qualcomm drivers and put in some flags, or migrate to the Zen Bootloader which handles all of this for us. 

Heres my fix:
```
  # Use Latest Linux Zen kernel 
  boot.kernelPackages = pkgs.linuxPackages_zen;

  # Enable redistributable firmware (needed for Qualcomm Wi-Fi)
  hardware.enableRedistributableFirmware = true;

  # Ensure firmware package is present
  hardware.firmware = with pkgs; [
    linux-firmware
  ];
```
I was able to get it working on kernel 6.14 using a terrifying amount of kernel params but Im genuinely unsure on how reliable that system is.
