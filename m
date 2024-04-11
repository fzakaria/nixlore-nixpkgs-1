From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betaflight Configurator Can't Flash & Doesnt Ship Needed Udev Rules.
Date: Thu, 11 Apr 2024 09:19:57 +0000
Message-ID: <303151.c2049274898@nixpkgs.nixlore.dev>
In-Reply-To: <303151@nixpkgs.nixlore.dev>
References: <303151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303151#issuecomment-2049274898
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @n8raid , thank you for the detailed issue! Its very nice to see someone going all the way to document an issue and exercise different attempts at fixing it. I see a couple of questions, and I try to answer them/give background.

> but the group is plugdev.

This is a historical thing. I would advice against using `plugdev` and instead promote [`uaccess` with udev](https://wiki.archlinux.org/title/udev#Allowing_regular_users_to_use_devices). Essentially, modern udev makes sure that devices which are tagged to be *u**ser **access**ible. An important catch is, that your udev rules tagging with `uaccess` **have to be lexically before `73-seat-late.rules`**.
See https://github.com/systemd/systemd/issues/4288 for more info.

> Any way to automatically add the user to the appropriate group and the udev rules?

No. Installing a package in Nix is available to unprivileged users. Conversely, installing udev rules has to be a privileged operation, because otherwise one easily can create udev rules allowing them to access any and all devices without elevated privileges, thus resulting in huge security issues.

> Why can I connect to the serial port with the configuration but not to the bootloader?

(You did not ask this question, but its likely relevant for future readers)  
Normal connection (using the betaflight configurator to configure) goes over a serial port interface. Likely there is already a udev rule granting your user access to serialports (possibly using the `plugdev` or `dialout` group). However, when putting the flight controller to bootloader mode, it appears as an entirely different type of USB device to your computer, that is not a serial port but a [dfu device](https://manpages.org/dfu-util). Likely your system has no udev rule matching this kind of device, thus per default it is only accessible by root.

> How do I quickly fix this on NixOS?

(Also not asked by you, but likely relevant)

```nix
{
  services.udev.packages = [
    (writeTextDir "lib/udev/rules.d/70-stm32-dfu.rules" ''
      # DFU (Internal bootloader for STM32 and AT32 MCUs)
      SUBSYSTEM=="usb", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="df11", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess"
    '')
  ];
}
```
^ untested, I can't access my equipment right now, would be happy to hear if this works for you as well.

Finally: Maybe we can do the same like the `picoscope` pkg to ease this process for betaflight-configurator users in the future?

https://github.com/NixOS/nixpkgs/blob/762b3b24c9fab5c4beb1c590f7c7b59a46640932/pkgs/applications/science/electronics/picoscope/default.nix#L117-L119
