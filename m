From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Thu, 17 Oct 2024 16:05:20 +0000
Message-ID: <336633.c2419948256@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2419948256
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My tuxedo has

> White backlit keyboard, means that the writing on the keys have backlight! Brightness can be controlled and deactivated by special keys.

hence I can see

```
ls /sys/devices/platform/tuxedo_keyboard/leds/
white:kbd_backlight
```

But when I do this

```
echo "51" | sudo tee /sys/devices/platform/tuxedo_keyboard/leds/white:kbd_backlight/brightness
51
```

The keyboard still shows no light :-(
