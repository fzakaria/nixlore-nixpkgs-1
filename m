From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: discord tab crashes, but not in firefox-bin
Date: Sun, 27 Oct 2024 20:58:44 +0000
Message-ID: <332540.c2440172701@nixpkgs.nixlore.dev>
In-Reply-To: <332540@nixpkgs.nixlore.dev>
References: <332540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332540#issuecomment-2440172701
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The crash does not happen for me anymore...
> > Firefox: 131.0.3 nixpkgs: [2768c7d](https://github.com/NixOS/nixpkgs/commit/2768c7d042a37de65bb1b5b3268fc987e534c49d)
> 
> I can still reproduce this crash on firefox 131.0.3 and nixpkgs [4c2fcb0](https://github.com/NixOS/nixpkgs/commit/4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0).
> 
> Repro:
> 
>     1. Click "User settings" iron on left-bottom side.
> 
>     2. Click "Voice & Video" on the left menu, and it should get access to your microphone and display the volume at real time in "Input sensitivity". It's working well yet.
> 
>     3. Under "MIC TEST" and click "Let's check" (should play the voice back to me), it will immediately trigger a tab crash.
> 
> 
> I'm using KDE wayland and pipewire. Sound recording and playing work in other programs (eg. Telegram voice chat). According to the repro, it may be related to audio playback which other programs usually do not?
> 
> ```nix
> {
>   security.rtkit.enable = true;
>   services.pipewire = {
>     enable = true;
>     alsa.enable = true;
>     pulse.enable = true;
>   };
> }
> ```

Now the tab is crashing. I think I've only tested if others can hear me, but not if I can hear them. Seems to be related to audio playback.

Sorry for the noise :)
