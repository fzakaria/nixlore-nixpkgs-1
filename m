From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tuxedo drivers module
Date: Wed, 25 Sep 2024 17:10:11 +0000
Message-ID: <343483.c2374670948@nixpkgs.nixlore.dev>
In-Reply-To: <343483@nixpkgs.nixlore.dev>
References: <343483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343483#issuecomment-2374670948
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I pointed my nixpkgs to this branch and tried to see if it works. It looks like it does not.
I tried with kernel versions 6.6 6.10 and 6.11.

The kernel modules are loaded:
```
lsmod | grep tuxedo
tuxedo_io              24576  1
tuxedo_keyboard       106496  3 clevo_acpi,tuxedo_io,clevo_wmi
tuxedo_compatibility_check    12288  1 tuxedo_keyboard
led_class_multicolor    16384  1 tuxedo_keyboard
battery                28672  1 tuxedo_keyboard
sparse_keymap          12288  1 tuxedo_keyboard
led_class              20480  7 r8169,snd_hda_codec_generic,videodev,input_leds,iwlmvm,tuxedo_keyboard,led_class_multicolor
```

But I am unable to change keyboard backlight color, tried with hotkey, via gnome-interface and tuxedo-rs.
None of the above works.

How can I debug this? Thanks.
