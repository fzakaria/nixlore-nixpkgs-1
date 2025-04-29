From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 3.1.2 -> 3.2.0, linux audio fix
Date: Tue, 29 Apr 2025 22:15:33 +0000
Message-ID: <401236.c2840360364@nixpkgs.nixlore.dev>
In-Reply-To: <401236@nixpkgs.nixlore.dev>
References: <401236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401236#issuecomment-2840360364
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordMZTE please check my latest commit, I've tested on two different Linux machines (one on Pipewire, the other just Pulseaudio) and audio seems to work fine.
I've disabled JACK by default, and both Pulseaudio and ALSA use sensible defaults found in other derivations.

I've also enabled `enableParallelBuilding`, which gives a decent speedup and seems to work fine.

Interestingly enough, kew 3.1.2 works on a Pipewire installation, whilst it doesn't on Pulseaudio one 🤔 
The new changes make `kew` work on both systems.
