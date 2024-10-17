From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Thu, 17 Oct 2024 15:41:37 +0000
Message-ID: <336633.c2419894770@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2419894770
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@papanito do you have something like this?
```bash
/sys/devices/platform/tuxedo_keyboard/leds/rgb:kbd_backlight
```
Try changing `brightness` or `multi_intensity` in there.
```bash
echo "51" | sudo tee /sys/devices/platform/tuxedo_keyboard/leds/rgb:kbd_backlight/brightness
echo "0 255 0" | sudo tee /sys/devices/platform/tuxedo_keyboard/leds/rgb:kbd_backlight/multi_intensity
```
