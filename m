From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 10:45:38 +0000
Message-ID: <349975.c2424836723@nixpkgs.nixlore.dev>
In-Reply-To: <349975@nixpkgs.nixlore.dev>
References: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975#issuecomment-2424836723
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm running a memtest86+ on my workstation (no errors so far), I tried to build my workstation flake on my laptop (with stable XFS filesystem), and I'm getting exactly the same error:

```
❯ nixos-rebuild build --flake .#naunau
building the system configuration...
error: builder for '/nix/store/h6c8crx2vgds4b9fdh1p8l2x1k3gz4bh-udev-rules.drv' failed with exit code 1;
       last 25 log lines:
       > Copying /nix/store/p8hdrby0fdg6m9w5lrx5s9fi2bzpk5hw-libinput-1.26.2/lib/udev/rules.d/80-libinput-device-groups.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/80-libinput-device-groups.rules
       > Copying /nix/store/p8hdrby0fdg6m9w5lrx5s9fi2bzpk5hw-libinput-1.26.2/lib/udev/rules.d/90-libinput-fuzz-override.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/90-libinput-fuzz-override.rules
       > Adding rules for package /nix/store/lg2yc4pq6p7s68j0hvqqhfzj186dg56r-joycond-unstable-2021-07-30
       > Copying /nix/store/lg2yc4pq6p7s68j0hvqqhfzj186dg56r-joycond-unstable-2021-07-30/etc/udev/rules.d/72-joycond.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/72-joycond.rules
       > Copying /nix/store/lg2yc4pq6p7s68j0hvqqhfzj186dg56r-joycond-unstable-2021-07-30/etc/udev/rules.d/89-joycond.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/89-joycond.rules
       > Adding rules for package /nix/store/0jc215rdcd9brb9mwadvv5ix2kf8k8b9-fwupd-1.9.25
       > Copying /nix/store/0jc215rdcd9brb9mwadvv5ix2kf8k8b9-fwupd-1.9.25/lib/udev/rules.d/90-fwupd-devices.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/90-fwupd-devices.rules
       > Adding rules for package /nix/store/hfp3xwh0b0kiw7yai4ibf67hmfi9gg94-bluez-5.78
       > Copying /nix/store/hfp3xwh0b0kiw7yai4ibf67hmfi9gg94-bluez-5.78/lib/udev/rules.d/97-hid2hci.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/97-hid2hci.rules
       > Adding rules for package /nix/store/6blw3fr6rlz6i95hafdkffw97dx60fkk-system-config-printer-1.5.18
       > Copying /nix/store/6blw3fr6rlz6i95hafdkffw97dx60fkk-system-config-printer-1.5.18/etc/udev/rules.d/70-printers.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/70-printers.rules
       > Adding rules for package /nix/store/40mb4yjaa3zydd9vbr7mh01m2yifxbl6-pipewire-1.2.5
       > Copying /nix/store/40mb4yjaa3zydd9vbr7mh01m2yifxbl6-pipewire-1.2.5/lib/udev/rules.d/90-pipewire-alsa.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/90-pipewire-alsa.rules
       > Adding rules for package /nix/store/9px2wd610qjmpq0xq8bfdakrgq0qy8x5-light-1.2.2
       > Copying /nix/store/9px2wd610qjmpq0xq8bfdakrgq0qy8x5-light-1.2.2/lib/udev/rules.d/90-backlight.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/90-backlight.rules
       > Adding rules for package /nix/store/yv2p41mws5r9m9dp78467w8hcz0x4ajx-android-udev-rules-20240829
       > Copying /nix/store/yv2p41mws5r9m9dp78467w8hcz0x4ajx-android-udev-rules-20240829/lib/udev/rules.d/51-android.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/51-android.rules
       > Adding rules for package /nix/store/zds8rl1g20gpf8m3jhn1mqzf7k50hrml-usb-modeswitch-data-20191128
       > Copying /nix/store/zds8rl1g20gpf8m3jhn1mqzf7k50hrml-usb-modeswitch-data-20191128/lib/udev/rules.d/40-usb_modeswitch.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/40-usb_modeswitch.rules
       > Adding rules for package /nix/store/6p67f414mdzjl5va31gbbkkn42v1hhf1-steam-unwrapped-1.0.0.81
       > Copying /nix/store/6p67f414mdzjl5va31gbbkkn42v1hhf1-steam-unwrapped-1.0.0.81/etc/udev/rules.d/60-steam-input.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/60-steam-input.rules
       > Copying /nix/store/6p67f414mdzjl5va31gbbkkn42v1hhf1-steam-unwrapped-1.0.0.81/etc/udev/rules.d/60-steam-vr.rules to /nix/store/23iiv62pwmsmbd4g5xy1pcylw5d0i404-udev-rules/60-steam-vr.rules
       > Checking that all programs called by relative paths in udev rules exist in /nix/store/xg6f0c5pchmc2jq84s4np19j1rnn90mn-systemd-256.6/lib/udev... OK
       > Checking that all programs called by absolute paths in udev rules exist... FAIL
       > /bin/sh is called in udev rules but is not executable or does not exist
       For full logs, run 'nix log /nix/store/h6c8crx2vgds4b9fdh1p8l2x1k3gz4bh-udev-rules.drv'.
error: 1 dependencies of derivation '/nix/store/8p5l4yqx7l00hl3h09c7g2jp529a7yw1-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cl3dln1xqbmgmaivqrblxix54b9afmfw-nixos-system-naunau-24.11.20241018.4c2fcb0.drv' failed to build
```

So it really seems there is a bug in nixpkgs, and it's not a broken filesystem or a memory module that caused corruption.
