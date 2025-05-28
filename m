From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Wed, 28 May 2025 22:02:48 +0000
Message-ID: <352308.c2917716088@nixpkgs.nixlore.dev>
In-Reply-To: <352308@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#issuecomment-2917716088
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because lgpio isn't really working here, for reasons I have yet to understand, but "can not open gpiochip" is the symptom. I even didn't install RPi.GPIO because it defintely doesn't seem to work against any recent kernel, so it skips that, and then finally seems to work via pigpio as long as pigpiod is running.

`lgpio` wants direct access to `/dev/gpiochip*` so I had to modify an existing udev rule to explicitly give it access via the `gpio` group:

```
  services.udev.extraRules = ''
    KERNEL=="gpiomem", GROUP="gpio", MODE="0660"
    SUBSYSTEM=="gpio", KERNEL=="gpiochip*", ACTION=="add", PROGRAM="${pkgs.bash}/bin/bash -c '${pkgs.coreutils}/bin/chgrp gpio /dev/%k && chmod 660 /dev/%k && ${pkgs.coreutils}/bin/chgrp -R gpio /sys/class/gpio && ${pkgs.coreutils}/bin/chmod -R g=u /sys/class/gpio'"
    SUBSYSTEM=="gpio", ACTION=="add", PROGRAM="${pkgs.bash}/bin/bash -c '${pkgs.coreutils}/bin/chgrp -R gpio /sys%p && ${pkgs.coreutils}/bin/chmod -R g=u /sys%p'"
```

Once I do that, `lgpio` seems to work when it accesses `/dev/gpiochip0` as a nonroot user in the gpio group:

```
  >>> import lgpio; lgpio.gpiochip_open(0)
 1
```
The bit I added is `${pkgs.coreutils}/bin/chgrp gpio /dev/%k && chmod 660 /dev/%k &&`.  I cargo-culted it from https://github.com/NVIDIA/jetson-gpio/blob/master/lib/python/Jetson/GPIO/99-gpio.rules . I have no idea what the other stuff in the PROGRAM of SUBSYSTEM=="gpio", KERNEL=="gpiochip*", ACTION=="add" does, I cargo-culted that too. :)  I'll likely try to get the stuff I added into nixos-hardware somehow, though.

Anyway, it appears both pigpio and lgpio are working here on the Pi4B after the right permissions are changed and kernel flags are added.
