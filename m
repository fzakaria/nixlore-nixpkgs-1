From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libAppleWM: 1.4.1 -> 1.4.1-unstable-2021-01-04
Date: Wed, 30 Oct 2024 19:00:49 +0000
Message-ID: <351776.c2448101673@nixpkgs.nixlore.dev>
In-Reply-To: <351776@nixpkgs.nixlore.dev>
References: <351776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351776#issuecomment-2448101673
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly doesn’t seem to fix the build:
>
> ```
> /nix/store/isgsi0yl9z8g2r9iaixh1ziszf47apm4-bash-5.2p37/bin/bash ../libtool --silent --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..    -I/nix/store/q7bngy6aghr8z9hsx0mj2bnkmri1nknw-xorgproto-2024.1/include -I/nix/store/0f342khrmnp62q99ak3s0ghrym5d3w00-libX11-1.8.10-dev/include -I/nix/store/p2fycb7yz6zh0pqc0bkrss2s7b06wfas-libXext-1.3.6-dev/include  -Wall -Wpointer-arith -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wnested-externs -fno-strict-aliasing -Wbad-function-cast -Wformat=2  -F/System/Library/Frameworks/ApplicationServices.framework/Frameworks -I../include -I../include/X11 -I../include/X11/extensions -g -O2 -c -o applewm.lo applewm.c
> applewm.c:43:10: fatal error: 'HIServices/Processes.h' file not found
> #include <HIServices/Processes.h>
>          ^~~~~~~~~~~~~~~~~~~~~~~~
> applewm.c:43:10: note: did not find header 'Processes.h' in framework 'HIServices' (loaded from '/System/Library/Frameworks/ApplicationServices.framework/Frameworks')
> 1 error generated.
> ```
>
> Unclear to me whether it’s loading it from the SDK and that’s still not enough, or whether `-F` is actually not being interpreted relative to the `SDKROOT` for some reason. Will try to investigate.

`-F` doesn't seem to be relative to `$SDKROOT`.  using your branch that bumps to sdk-11 for x86 it works just fine when prepending `$SDKROOT` to the path specified in `-F`.
