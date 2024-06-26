From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Wed, 26 Jun 2024 20:45:14 +0000
Message-ID: <302059.c2192598395@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2192598395
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to boil down to these two nvidia bugs:

- https://github.com/NVIDIA/open-gpu-kernel-modules/issues/341
- https://github.com/NVIDIA/open-gpu-kernel-modules/issues/458

As per the upstream issues, rather than just disabling simpledrm (which will break the framebuffer), we should get nvidia to actually do that job:

```nix
hardware.nvidia.modesetting.enable = true;
boot.kernelParams = [ "nvidia-drm.fbdev=1" ];
```

Then disabling simpledrm is no longer necessary either, as the hand-off seems to happen correctly.

It's supposed to have been fixed in the kernel, but for some reason we're still hitting it. Would be interesting to know what kinds of kernels people are running?

```console
tlater ~ $ uname -a
Linux yui 6.9.4-xanmod1 #1-NixOS SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 x86_64 GNU/Linux
```
