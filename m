From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Mon, 09 Sep 2024 18:19:04 +0000
Message-ID: <322400.c2338792590@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2338792590
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did put the video driver configuration so I don't think that was the issue. But your comment made me realize one thing that could be the cause. Since I'm deploying this flake in a headless machine, which I access only through ssh, I had services.xserver.enabled = false;. I assumed that xserver would only be needed if had GUI/DEs.

This is the same for me, my machine is headless and I access through SSH. However I still have to set `services.xserver.videoDrivers = ["nvidia"];`. I also have `services.xserver.enable` unset (so the default is `false`).

What's important is that when you alter `services.xserver.videoDrivers` and run the activation, you need to restart the machine for that to take effect.

Could it be that you had the `nvidia` value in the `services.xserver.videoDrivers`, and that it didn't work until you restarted the machine?

> Should one enable xserver in this case even without GUI applications? If the xserver is only needed to insert the drivers, I guess hardware.nvidia-container-toolkit should insert by itself.

No, no need to `services.xserver.enable = true;`, but you still need to add `"nvidia"` to the `services.xserver.videoDrivers` list. This will add `nvidia_x11` to the `environment.systemPackages` list among other things.

https://github.com/NixOS/nixpkgs/blob/f6b2548c6042d1989c977d69347b256a1c34686a/nixos/modules/hardware/video/nvidia.nix#L8-L9 and what follows using them is what changes the behavior :)
