From: "mahtaran" <mahtaran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: how to set permissions for `wluma`
Date: Fri, 22 Mar 2024 03:00:45 +0000
Message-ID: <263639.c2014250262@nixpkgs.nixlore.dev>
In-Reply-To: <263639@nixpkgs.nixlore.dev>
References: <263639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263639#issuecomment-2014250262
X-GitHub-Login: mahtaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggested way to do this seems to be installing the `udev` rules, which can be found [here](https://github.com/maximbaz/wluma/blob/main/90-wluma-backlight.rules), and adding your user to the `video` group. I hacked together my own `services.udev.extraRules` to do so:

```nix
services.udev.extraRules = ''
  SUBSYSTEM=="backlight", ACTION=="add", \
    RUN+="${pkgs.coreutils}/bin/chgrp video /sys/class/backlight/%k/brightness", \
    RUN+="${pkgs.coreutils}/bin/chmod g+w /sys/class/backlight/%k/brightness"
  SUBSYSTEM=="leds", ACTION=="add", \
    RUN+="${pkgs.coreutils}/bin/chgrp video /sys/class/leds/%k/brightness", \
    RUN+="${pkgs.coreutils}/bin/chmod g+w /sys/class/leds/%k/brightness"
''
```
