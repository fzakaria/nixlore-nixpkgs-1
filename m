From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Wed, 22 Nov 2023 23:07:57 +0000
Message-ID: <267335.c1823611784@nixpkgs.nixlore.dev>
In-Reply-To: <267335@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#issuecomment-1823611784
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could check that the patch doesn't break anything on my machine. I've little to no idea as to what's going on and hope that the tagged people know better, but I think that if this addresses your use-case and doesn't break other known set-ups, then it's fine to merge until we get error reports and learn more.

Does the kernel not have any ugh dependency mechanism to decide which order to load modules in? E.g. I see

```bash
❯ depmod -b /run/booted-system/kernel-modules/ -n
...
misc/nvidia-uvm.ko: misc/nvidia.ko kernel/drivers/gpu/drm/drm.ko.xz kernel/drivers/video/backlight/backlight.ko.xz kernel/drivers/base/firmware_loader/firmware_class.ko.xz
...
```

What does that mean?
