From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Mon, 27 May 2024 18:22:22 +0000
Message-ID: <315127.c2133911033@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2133911033
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M1N0RM1N3R from you glxinfo output, something is wrong with graphics drivers (it should list a bunch of glx visuals and other stuff). What GPUs do you have, and are you on xorg or wayland?

If you're using xorg, check whether you see any glx errors in the log: `sudo cat /var/log/X.0.log | grep glx`.

> I suppose I can still get away with just running the AppImage semi-directly for now, using a shell script to set some env vars to make it use the dGPU instead of the iGPU for a decent framerate.

I'm surprised that it works with the AppImage, but not from nixpkgs (nixpkgs osu-lazer-bin package just wraps the AppImage). Does the AppImage start with your iGPU?
I've never used optimus/prime or dealt with multiple GPUs, so most I can do is use Google. Try running osu! with prime offloading: `__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia nix run nixpkgs/nixos-unstable#osu-lazer-bin --impure`. Also take a look at system76's docs: https://support.system76.com/articles/graphics-switch-pop/.
