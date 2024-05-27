From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Mon, 27 May 2024 19:20:06 +0000
Message-ID: <315127.c2133960625@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2133960625
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What GPUs do you have, and are you on xorg or wayland?

I have the integrated graphics in my Intel 10750H (IIRC from when Winderrs would tell me that) CPU, and an RTX 2070 Super Max-Q for a dedicated GPU in this Taiwanese aluminum slab.
Pop!_OS currently runs on X11, judging by what's in the Settings app under About...

> If you're using xorg, check whether you see any glx errors in the log

There was nothing in that log file. Hell, there *isn't **even*** a log file there.
```console
~ via 🐍 v3.10.12 
nu ❯ sudo cat /var/log/X.0.log | grep glx
cat: /var/log/X.0.log: No such file or directory
```

> Does the AppImage start with your iGPU?

By default it does when I just double-click the AppImage, albeit at a nigh-unplayable framerate that's better measured in seconds per frame when there's more than a few notes on screen at a time. [That was fun to troubleshoot.](https://github.com/ppy/osu/discussions/28044)

> Try running osu! with prime offloading

That's exactly what I've been doing with my script. (OK, I have a few more vars, but what the hell) [Here's my script if you're curious.](https://gist.github.com/M1N0RM1N3R/b5245ff2d0c1206308cd8d963733ed24)
Running that command (plus `NIXPKGS_ALLOW_UNFREE=1` so it won't yell at me for one library ppy used) yields the same result as before. The only noticeable difference in the `runtime.log` is the timestamps:
```console
~ via 🐍 v3.10.12 
nu ❯ NIXPKGS_ALLOW_UNFREE=1 __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia nix run nixpkgs/nixos-unstable#osu-lazer-bin --impure

~ via 🐍 v3.10.12 took 6s 
nu ❯ 
```
[1716835172.auth.log](https://github.com/NixOS/nixpkgs/files/15459124/1716835172.auth.log)
[1716835172.network.log](https://github.com/NixOS/nixpkgs/files/15459125/1716835172.network.log)
[1716835172.runtime.log](https://github.com/NixOS/nixpkgs/files/15459126/1716835172.runtime.log)

> Also take a look at system76's docs

I double-checked, and I am in the NVIDIA graphics mode. That, or this command is lying to my face:
```console
~ via 🐍 v3.10.12 took 6s 
nu ❯ sudo system76-power graphics
[sudo] password for ps: 
nvidia
```

If y'all have any more questions, I'm mostly ears. (because if I were *all* ears, I wouldn't have any vital organs)
