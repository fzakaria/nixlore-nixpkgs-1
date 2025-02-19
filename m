From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Wed, 19 Feb 2025 22:28:52 +0000
Message-ID: <347792.c2669904409@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2669904409
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't been able to so far, and it even seems that, in whatever cursed setup I have created, muvm doesn't even get as far as processing its arguments. Both `muvm wine` and `muvm foo` result in the same OS error 2 (file not found).

Did you miss patching the path of `systemd-udevd`? Commenting that out gives me the same symptoms as you're describing. It could also be that you didn't set `OPENGL_DRIVER` or `CURRENT_SYSTEM`, since AsahiLinux/muvm#38 doesn't do anything without them.

I've pushed the exact version I'm using at https://github.com/Liamolucko/nix-config (which doesn't require setting `OPENGL_DRIVER`/`CURRENT_SYSTEM`).

> From my understanding, it seems that muvm is trying to access paths which don't exist on NixOS. From our end, wouldn't it be easier just to make some symlinks ourselves to accommodate for where muvm expects to find drivers?

No, not really (well, that is the case with `systemd-udevd`, but not the GPU drivers). The problematic accesses to the GPU drivers are coming from x86_64 programs running inside muvm, not muvm itself, which are still coming from nixpkgs and so are still designed to run on NixOS.

The problem is that the path in `/run/opengl-driver` at which x86_64 programs are expecting to find their x86_64 GPU drivers is already taken up by the host's aarch64 GPU drivers. So we need programs running inside FEX to see x86_64 drivers at the same path that regular programs see aarch64 drivers, which is what the purpose of a FEX rootfs is.
