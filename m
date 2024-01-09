From: "kquote03" <kquote03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Tue, 09 Jan 2024 05:37:46 +0000
Message-ID: <271847.c1882442291@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-1882442291
X-GitHub-Login: kquote03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with the same errors in journalctl https://github.com/NixOS/nixpkgs/issues/275431#issuecomment-1882431145

My internal laptop mic isnt recognized by pipewire or pulse, but I tried to record from a sink (using an application called broo, it just redirects mumble output to a sink) and when I connect the output of mumble to me speakers I can definitely hear my voice, but when I connect it to the sink, the application (firefox, discord, etc) doesnt receive any audio.

What's interesting is audacity's behaviour:
On the ALSA backend my laptop's internal mic IS recognized and works just fine! (I thought it was a driver bug). However, when switching to the "pulse" ALSA device it doesn't work.
On the JACK backend my laptop's internal mic is also recognized (unlike in pulse/pavucontrol) but it doesn't get any data.

I've tried this on both 23.11 and unstable. Here's my audio config:
```
  # Enable sound.
  sound.enable = true;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

```
