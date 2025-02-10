From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak6-client: Prevents Audio Playback for other Applications
Date: Mon, 10 Feb 2025 19:45:39 +0000
Message-ID: <380970.c2649073272@nixpkgs.nixlore.dev>
In-Reply-To: <380970@nixpkgs.nixlore.dev>
References: <380970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380970#issuecomment-2649073272
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue, after joining a voice channel I can speak and hear other people, and playing a video in the background works (doesn't matter if I start the video before or after teamspeak).

However I had a similar issue with `osu-lazer` package, where IIRC while the app was running, I couldn't start a video in firefox (youtube kept buffering) until I closed the app. I solved that with `services.pipewire.alsa.enable = true`, can you also try that? If that still doesn't work can you post your sound related config, and try my whole sound config?:
```nix
  services.pipewire = {
    enable = true;
    alsa.enable = true; # required for osu!
    pulse.enable = true;
  };
``` 

And these are my microphone options:

![Image](https://github.com/user-attachments/assets/347d7672-4803-4d62-a959-35be7aa227d5)
