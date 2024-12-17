From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Davinci-Resolve-Studio: Add udev rule for hardware dongle
Date: Tue, 17 Dec 2024 23:15:41 +0000
Message-ID: <364646.c2549859679@nixpkgs.nixlore.dev>
In-Reply-To: <364646@nixpkgs.nixlore.dev>
References: <364646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364646#issuecomment-2549859679
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. To add a little more detail to the initial bug report the missing line in the udev rules for the dongle is
```
SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="096e", MODE="0666" 
```
according to the setup in [makeresolvedeb](https://www.danieltufvesson.com/makeresolvedeb). Still couldn't get the Micro Panel to work though, but that's another topic.
