From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Wed, 23 Oct 2024 15:13:46 +0000
Message-ID: <336633.c2432579443@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2432579443
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chmanie looks fine so far. You could test if the `Fn` keys control the `brightness`. If your DM/WM does not comply with that and your InfintyBook has also only a "white" keyboard backlight, you maybe have to do this instead: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2419948256

For the failed temperature reading I am not sure whether this driver or a generic one for the Intel or AMD platform provides this sensor. Try running `sensors-detect` of the `lm-sensors` package and look into `/etc/sysconfig/lm_sensors` afterwards. Then add them to `boot.kernelModules` and see whether this ERROR from `tailord` goes away.
