From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak6-client: Prevents Audio Playback for other Applications
Date: Tue, 11 Feb 2025 08:38:38 +0000
Message-ID: <380970.c2650131179@nixpkgs.nixlore.dev>
In-Reply-To: <380970@nixpkgs.nixlore.dev>
References: <380970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380970#issuecomment-2650131179
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly that this does not block your audio playback, perhaps a difference between desktops, I am currently using KDE.

My PipeWire service is already set up to provide Alsa and PulseAudio.
```Nix
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
```

I've done some more experimenting and think maybe the proper Audio libraries are simply missing at runtime.

```Nix
lib.makeLibraryPath [
  udev
  libGL
  libpulseaudio
  pipewire
]
```

Just adding `pipewire` here didn't change anything, it can be left out again.

But after adding `libpulseaudio`, TeamSpeak 6 actually accesses the audio devices via PulseAudio (proper device names, no square brackets with `plughw`).

![PulseAudio](https://github.com/user-attachments/assets/526e4c34-f7a6-43f4-b1c7-56131b6aa774)

This also means that playback in other applications is no longer affected.

In contrast to the BuildInputs, I don't think this list can be overwritten so easily with an overlay if another library is missing at some point. Therefore, it might make sense to store it in a way that can be overwritten and then call `makeLibraryPath` with it.
