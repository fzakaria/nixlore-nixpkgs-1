From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Thu, 17 Oct 2024 14:59:18 +0000
Message-ID: <336633.c2419788996@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2419788996
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@papanito does this show any file:
```bash
realpath /run/*-system/kernel-modules/lib/modules/*/updates/src/tuxedo*
```
or (this is only the case before the latest commit where the build commands changed)
```bash
realpath /run/*-system/kernel-modules/lib/modules/*/tuxedo*
```
Also look whether your kernel loaded the modules:
```bash
lsmod | grep tuxedo
```
Report what is not the case. Did it work with an LTS kernel and the older `tuxedo-keyboard` package?
I am currently unsure if tuxedo has devices which do not need a driver and the backlight is part of the firmware. But there are devices which do not have any backlight.
Also, **without the driver** my device initializes the backlight in blue, but I cannot change the color or brightness. When it goes to sleep/suspend the backlight is gone :(
