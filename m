From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome collides with pipewire
Date: Sat, 08 Jun 2024 07:32:08 +0000
Message-ID: <317754.c2155855430@nixpkgs.nixlore.dev>
In-Reply-To: <317754@nixpkgs.nixlore.dev>
References: <317754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317754#issuecomment-2155855430
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that PipeWire is an alternate implementation of PulseAudio, and they can't coexist together without conflicting. [GNOME enables PulseAudio by default](https://github.com/NixOS/nixpkgs/blob/a7049a06b72789e419526a48c3d861c5ae810f62/nixos/modules/services/x11/desktop-managers/gnome.nix#L258) (whereas Plasma doesn't) so to use PipeWire instead of PulseAudio, PulseAudio has to be disabled first. I get that the error message is not that intuitive but I wonder how exactly we could improve it...
