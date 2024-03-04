From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with libinput/dconf/sddm
Date: Mon, 04 Mar 2024 16:11:19 +0000
Message-ID: <293278.c1976938917@nixpkgs.nixlore.dev>
In-Reply-To: <293278@nixpkgs.nixlore.dev>
References: <293278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293278#issuecomment-1976938917
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry, so I did a bit more checks and tests, and:
1. dconf is enabled on unstable but not on 23.11
1. Indeed, you are right, SDDM is in fact a completely unrelated bug. In fact, it depends on which field you click. If you click directly on password, then it is fine, you have access to the virtual keyboard (actually, I discovered another bug: I don’t know why but I cannot directly click on it, I need first to go to TTY 1 and come back to TTY 2 to be able to do any click… no idea if this is a hardware bug on my side, or on SDDM or NixOs, but I can reproduce this quite accurately. Dell touchpads are really bad in my experience, this one keeps clicking mechanically for no reason so it might be a hardware bug, just confused why it is solved when switching to TTY…)
2. The bug with setxkbmap is in fact not really with setxkbmap, but rather with KDE itself. To be more precise, if I type:
```
$ setxkbmap fr bepo
$ setxkbmap -option ctrl:swapcaps
```
then everything works as expected (even the bug with shortcuts that I describe below is solved). If I type only:
```
$ setxkbmap -option ctrl:swapcaps
```
then, this command seems to do nothing at all, and keeps KDE’s setting (that’s why I was confused when I first filled this bug). But KDE’s settings are as follows:

![image](https://github.com/NixOS/nixpkgs/assets/2164118/56106510-2f4e-44da-90bb-a517b84ef23f)

![image](https://github.com/NixOS/nixpkgs/assets/2164118/cfda1ee3-01e2-4737-8b0b-377e38e5b03d)

So I would expect ctrl and swap to be exchanged… but it is not the case as both are caps lock. So this bug in fact can be drammatically cleanned up as: *KDE’s ctrl swap with caps lock is not applied correctly*. It might be simpler to close this bug and start a new one…
