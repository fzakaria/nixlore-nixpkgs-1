From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Tue, 15 Oct 2024 17:20:10 +0000
Message-ID: <336633.c2414593066@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2414593066
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the config as @Keksgesicht mentioned in his comment. Build works fine, however somehow I still don't see any backlight on my keyboard.

I also have this
```
  boot = {
    initrd = {
      availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "nvme"
        "usb_storage"
        "usbhid"
        "sd_mod"
      ];
      kernelModules = [ ];
    };
    runSize = "50%";
    kernelModules = [ 
      "kvm-intel"
      "tuxedo_keyboard"
    ];
    kernelPackages = pkgs.linuxPackages_latest;
  };  
```
