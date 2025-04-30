From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-screensaver: Display power management timeouts not triggering with xf86-video-intel Xorg driver by default
Date: Wed, 30 Apr 2025 19:59:19 +0000
Message-ID: <403100.c2843133243@nixpkgs.nixlore.dev>
In-Reply-To: <403100@nixpkgs.nixlore.dev>
References: <403100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403100#issuecomment-2843133243
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I was actually writing a reply to this when this came up; this is `xf86-video-intel` weirdness apparently. On login, `xset q` actually returns this:
```sh
$ xset q
...
...
DPMS (Display Power Management Signaling):
  Standby: 60    Suspend: 0    Off: 120
  DPMS is Disabled
```

whereas on my AMD machines (i.e. ones with actually maintained drivers, though really I should be using modesetting on this one too but... no) it gives `DPMS is Enabled`. I can then run `xset dpms force on`, which makes it work, even honors the timeouts and turns off... until you touch the sliders again, then it disables DPMS again, and also the values don't change until the next session.

vm works as expected (hash matches) since it's using modesetting instead; the values changed as expected and the timeouts did indeed take effect.

I'm not going to bother with gpu passthrough to get `xf86-video-intel` in a VM for reproduction purposes so I'll assume that this is either the driver being weird due to being ancient, or `xfce4-screensaver` just not trusting it anymore and breaking it on purpose (might look through [the repo](https://gitlab.xfce.org/apps/xfce4-screensaver/) for it later if I care enough to see if this is the case, probably won't tho).

In the meantime, an autostart script that runs `xset dpms force on` at startup is sufficient enough for me, since I don't _really_ need to change the values all that frequently (actually want to manage that declaratively through home-manager's xfconf module), not closing this though for obvious reasons.

TL;DR This is what I get for using an ancient driver that everybody's sort of assumed is long dead (and it basically is), but which does [that one single thing](https://gitlab.freedesktop.org/xorg/xserver/-/issues/928) better than the "intended" one (just that one thing. modesetting is better in all the other ways), so I'm using it anyway. Surprised that distros still have the thing in their repos to this day anyway.
