From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Fri, 06 Jun 2025 23:02:10 +0000
Message-ID: <412648.c2951149024@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#issuecomment-2951149024
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the documentation is wrong, that's how I used this as well, with `modesetting` in `videoDrivers` regardless of offloading being enabled or not.

I don't know whether it is correct because I have not used X11 in years and I have never really dived deep into the mess of Xorg.conf.

With Wayland I never experienced this to my best recall.



Specifying `modesetting` does add more sections to `xorg.conf` and is a troubleshooting step (as from the documentation) in relation to the previous comments of it being required or not.

What may be the problem is that if you don't specify `modesetting` whatever happens in X11's backend may find both dGPUs to have `modesetting` enabled (which is what `nvidia_drm.modeset=1` does) and spawns a X server on both GPUs, and specifying `modesetting` constrains to the "first" GPU found. Then the reason why NVIDIA's X is never used is because of `DISPLAY` being defaulted to `:0`.
