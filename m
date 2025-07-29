From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Tue, 29 Jul 2025 22:02:59 +0000
Message-ID: <413932.c3134199746@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3134199746
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Radeon Display device:

```
03:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Navi 31 [Radeon RX 7900 XT/7900 XTX/7900 GRE/7900M] (rev ce)
```

hibernate was generally working pretty good for me (sometimes it would take several attempts to hibernate but would always work out in the end).

But then I converted from sway to niri. Both are wlroots based.

Now the computer displays the swaylock image, and then completely freezes. As in no keyboard, no network, etc. Ctrl+Alt+Fx doesn't do anything. Pushing the power button doesn't do anything (not sure if this is normal with niri), etc. I have to force power off and reboot.

I have tried various kernel versions from 6.6.99, 6.12.39, and whatever I got with `pkgs.linuxPackages_latest`, but the problem is the exact same.

journalctl shows normal running of things l like nix-gc.service; so perhaps it is just the network and console that have frozen and the computer is operating normally. But I can't tell.

I just noticed my network test was flawed, this computer automatically connects to wired+wifi automatically (thanks network-manager!) and has typical multi-homed issues due to using asymmetric network paths; will need to retest this. So perhaps it is just the console that is dead.

> [...] so I'm back to 6.12.31:) I guess something has been really unstable on the kernel side for AMD recently.

How did you switch to 6.12.31? I guess I should try, but somewhat doubtful.
