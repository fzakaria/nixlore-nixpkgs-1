From: "cician" <cician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Tue, 24 Dec 2024 17:13:46 +0000
Message-ID: <346443.c2561300068@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2561300068
X-GitHub-Login: cician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround that works for me. I'm not sure if OP or other commenters here have the same problem as me, but @bobvanderlinden's comment led me to this solution/workaround, at least we may have the same or similar problem.

I've added this to my NixOS config:
`hardware.bluetooth.settings.General.ControllerMode = "bredr";`
It disables bluetooth low energy mode. It's not a perfect solution because it may result in higher power usage, but it's better than not having BT headphones at all.  See [here](https://github.com/bluez/bluez/blob/dfb1ffdc95a00bc06d81a75c11ab5ad2e24d37bf/src/main.conf#L52) for more details.

In summary some possibly useful info about my case, if anyone needs it:
1. It's mediatek specific or at least dependent on the BT controller. It happens with my laptop's built-in WiFi/BT controller, but not with an ASUS USB BT adapter.
2. It's not BT headset specific. I tried two BT headsets and have the exact same behavior.
3. It's something to do with power saving and BT LE mode.
4. It worked well with kernels 6.10 and 6.11. Issues introduced with some changes backported to the 6.11 kernel that I received when upgrading to NixOS 24.11 and/or bluez. I didn't try the 6.6 LTS since I have other hardware that doesn't work there properly (intel sound card AND nvidia GPU). Some info on arch forums and a bluez bug lead me to believe it's the changes in the kernel.

edit: disregard my claim on the workaround with ControllerMode. It did not really work. I was confused at the time because it works in a specific situation where there's some background audio playing constantly and my testing was flawed. ControllerMode doesn't change anything.
