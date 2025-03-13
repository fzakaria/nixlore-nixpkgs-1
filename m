From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: support system wide pipewire-pulse service
Date: Thu, 13 Mar 2025 17:53:21 +0000
Message-ID: <389565.c2722240869@nixpkgs.nixlore.dev>
In-Reply-To: <389565@nixpkgs.nixlore.dev>
References: <389565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389565#issuecomment-2722240869
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't it be automatically pulled in since `WantedBy=pipewire.service`?

Just to make sure I've tested the same config with 6607cf789e541e7873d40d3a8f7815ea92204f32 and it doesn't work:
```
% systemctl status pipewire-pulse.service
○ pipewire-pulse.service - PipeWire PulseAudio Service
     Loaded: loaded (/etc/systemd/system/pipewire-pulse.service; linked; preset: ignored)
     Active: inactive (dead)
TriggeredBy: ○ pipewire-pulse.socket
% systemctl status pipewire-pulse.socket
○ pipewire-pulse.socket - PipeWire PulseAudio System Socket
     Loaded: loaded (/etc/systemd/system/pipewire-pulse.socket; linked; preset: ignored)
     Active: inactive (dead)
   Triggers: ● pipewire-pulse.service
     Listen: /run/pulse/native (Stream)
% nix shell nixpkgs#pulsemixer -c sudo pulsemixer
Failed to connect to pulseaudio: Connection refused
```
