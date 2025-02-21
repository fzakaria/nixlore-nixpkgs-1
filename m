From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Fri, 21 Feb 2025 16:41:58 +0000
Message-ID: <379095.c2675040355@nixpkgs.nixlore.dev>
In-Reply-To: <379095@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#issuecomment-2675040355
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is wayland, you can use wemeet-xwayland

Ah that's it, I was just looking at the desktop item.
```
➜ diff ./result/bin/wemeet ./result/bin/wemeet-xwayland 
53a54,61
> export XDG_SESSION_TYPE='x11'
> unset WAYLAND_DISPLAY
> LD_PRELOAD=${LD_PRELOAD:+':'$LD_PRELOAD':'}
> LD_PRELOAD=${LD_PRELOAD/':''/nix/store/wq53alqscp9q427iajgr1n1wqg6yk8la-wemeet-wayland-screenshare-0-unstable-2025-01-06/lib/wemeet/libhook.so'':'/':'}
> LD_PRELOAD='/nix/store/wq53alqscp9q427iajgr1n1wqg6yk8la-wemeet-wayland-screenshare-0-unstable-2025-01-06/lib/wemeet/libhook.so'$LD_PRELOAD
> LD_PRELOAD=${LD_PRELOAD#':'}
> LD_PRELOAD=${LD_PRELOAD%':'}
> export LD_PRELOAD
60d67
< if [[ $XDG_SESSION_TYPE == "wayland" ]]; then export LD_PRELOAD=/nix/store/wq53alqscp9q427iajgr1n1wqg6yk8la-wemeet-wayland-screenshare-0-unstable-2025-01-06/lib/wemeet/libhook.so${LD_PRELOAD:+:$LD_PRELOAD}; fi
```
If I did not get it wrong, it seems that we can move X11/Wayland detection logic into a single script so that user can directly start wemeet from the desktop entry without any burden?
