From: "mora-unie-youer" <mora-unie-youer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium applications have EGL errors and graphical glitches when using Ozone Wayland
Date: Sat, 24 Aug 2024 09:09:07 +0000
Message-ID: <334175.c2308239553@nixpkgs.nixlore.dev>
In-Reply-To: <334175@nixpkgs.nixlore.dev>
References: <334175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334175#issuecomment-2308239553
X-GitHub-Login: mora-unie-youer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that even when my AMD GPU is first in `/dev/dri`, Intel GPU is active in Chromium (and for some reason I can't force this, flags do not work with --ozone-platform=wayland).
But when Chromium in X11 mode, RX 5700 XT is active and everything is fine.

So, how I can reproduce my error:
1. RX 5700 XT must be **first** GPU in `/dev/dri`
2. Start Chromium (in my case I use google-chrome for testing) with `--ozone-platform=wayland`
3. Intel GPU is active instead of AMD GPU, and there's a lot of EGL errors with graphical glitches
