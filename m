From: "icefirex" <icefirex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betaflight Configurator Can't Flash & Doesnt Ship Needed Udev Rules.
Date: Mon, 20 Jan 2025 13:59:17 +0000
Message-ID: <303151.c2602499550@nixpkgs.nixlore.dev>
In-Reply-To: <303151@nixpkgs.nixlore.dev>
References: <303151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303151#issuecomment-2602499550
X-GitHub-Login: icefirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> ^ untested, I can't access my equipment right now, would be happy to hear if this works for you as well.
> 

```
services.udev.packages = [
    (pkgs.writeTextDir "lib/udev/rules.d/70-stm32-dfu.rules" ''
      # DFU (Internal bootloader for STM32 and AT32 MCUs)
      SUBSYSTEM=="usb", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="df11", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess"
    '')
  ];
```

This indeed solves the issue completely, tested and verified ✅
