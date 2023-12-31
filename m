From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 31 Dec 2023 01:19:24 +0000
Message-ID: <277661.c1872641804@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1872641804
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the derivation to only copy the file in the `PKGBUILD` you linked:

```nix
  postInstall = ''
    mkdir -p $out/lib/udev/
    install -m644 $src/usr/lib/udev/rules.d/83-hhd.rules $out/lib/udev/rules.d
  '';
```

If you search this repo, you'll see plenty of `$out/lib/udev/rules.d` and no `$out/usr/lib/udev/rules.d`, so I think this is correct.  However, I'm still seeing https://github.com/hhd-dev/hhd/issues/8.

```bash
$ lsmod | grep playstation
hid_playstation        36864  0
led_class_multicolor    16384  1 hid_playstation
ff_memless             16384  2 xpad,hid_playstation
hid                   172032  15 i2c_hid,usbhid,hid_multitouch,hid_sensor_hub,hid_playstation,hid_generic,amd_sfh,uhid
led_class              24576  8 snd_hda_codec_generic,mt76,sdhci,input_leds,xpad,hid_playstation,ideapad_laptop,led_class_multicolor
```
