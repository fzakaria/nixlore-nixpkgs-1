From: "quantumpotato" <quantumpotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Thu, 26 Dec 2024 20:07:25 +0000
Message-ID: <365577.c2563068854@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2563068854
X-GitHub-Login: quantumpotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bought one of these: https://www.lenovo.com/us/en/p/laptops/thinkpad/thinkpadp/lenovo-thinkpad-p14s-gen-5-14-inch-amd-mobile-workstation/

and I have a similar microphone issue. I was able to have it work briefly - tested in Audacity. Now I get no audio pickup.

`pamixer --list-sources` says both the Audio Controller Headphones Stereo Microphone and Audio Controller Digital Microphone are Suspended. It's a laptop and I've never plugged in a peripheral.

The hardware "microphone muted" light stays on. If I tap it, the OS will toggle "Microphone Muted / Microphone <volume shown>", but I cannot get anything to record it.

My config:
```
security.rtkit.eanble = true;

services.pipewire = true {
  enable = true;
  systemWide = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  jack.enable = true;
  pulse.enable = true;
};
```
I was able to get `wpctl` to show the microphone as unmuted with a toggle, but it stays effectively muted (nothing records).
