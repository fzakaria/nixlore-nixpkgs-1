From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumblebee: add xf86inputmouse to x11 modules
Date: Sat, 15 Jun 2024 16:43:38 +0000
Message-ID: <282646.c2170291283@nixpkgs.nixlore.dev>
In-Reply-To: <282646@nixpkgs.nixlore.dev>
References: <282646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282646#issuecomment-2170291283
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this by rebasing your commit onto my current `nixos-version --revision` (42f4c8c5f480f520dce56d13fa2d19e10946dbff).

I am using bumblebee and intel-virtual-output to use external monitors on a Thinkpad P52 with a Quadro P1000 GPU.
For me, this already works fine without your fix. I have no complains. (As long as I don't do anything weird, like trying to sleep or hibernate...)
Although, I can see the same error message in the log, every time I do something with the nvidia card: `intel-virtual-output`, or `optirun glxgears`.
But that has never bothered me.
```
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (EE) Failed to load module "mouse" (module does not exist, 0)
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (WW) NVIDIA: No DRM device: Direct render devices found but none could be
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (WW) NVIDIA:     used.
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (WW) NVIDIA(0): Option "NoLogo" is not used
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (WW) Warning, couldn't open module mouse
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (EE) Failed to load module "mouse" (module does not exist, 0)
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (WW) Warning, couldn't open module libinput
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (EE) Failed to load module "libinput" (module does not exist, 0)
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (WW) Warning, couldn't open module libinput
Jun 15 17:56:15 A014 bumblebeed[1212]: [XORG] (EE) Failed to load module "libinput" (module does not exist, 0)
```

Now, with your change, the mentioned `EE) Failed to load module "mouse" ` is indeed gone:
```
Jun 15 18:03:22 A014 bumblebeed[1201]: [XORG] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Jun 15 18:03:22 A014 bumblebeed[1201]: [XORG] (WW) NVIDIA: No DRM device: Direct render devices found but none could be
Jun 15 18:03:22 A014 bumblebeed[1201]: [XORG] (WW) NVIDIA:     used.
Jun 15 18:03:22 A014 bumblebeed[1201]: [XORG] (WW) NVIDIA(0): Option "NoLogo" is not used
Jun 15 18:03:22 A014 bumblebeed[1201]: [XORG] (WW) Warning, couldn't open module libinput
Jun 15 18:03:22 A014 bumblebeed[1201]: [XORG] (EE) Failed to load module "libinput" (module does not exist, 0)
```

BUT now the mouse cursor on external monitors is lagging/jumping around. Only when moving. Hardly noticeable when moving slowly. But very noticeably when moving fast.
This sounds very much like multiple actors are calculating the mouse position differently.
And indeed, if I revert my non-standard mouse acceleration settings from `flat` to the default `adaptive` profile, the lag is gone:
```
#xinput set-prop 12 "libinput Accel Profile Enabled" 0 1 0 # flat
xinput set-prop 12 "libinput Accel Profile Enabled" 1 0 0 # adaptive
```
But I like the flat profile and don't yet know how to enable it in bumblebees xserver.

So, it appears, that in my case it was positive, that the `mouse` module did not load.

Now, I wonder if the mouse lag is also related to the other error in my logs:
`(EE) Failed to load module "libinput" (module does not exist, 0)`
Would the mouse lag be fixed if the `libinput` module would load?

Or, in my case, maybe I should try to stop x11 from even trying to load both the `mouse` and `libinput` modules? They do not appear to be necessary at all.
