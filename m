From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: add the ability to create an alsa ucm profile and send alsa hints to specific cards
Date: Tue, 02 Jan 2024 20:26:05 +0000
Message-ID: <276914.c1874510007@nixpkgs.nixlore.dev>
In-Reply-To: <276914@nixpkgs.nixlore.dev>
References: <276914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276914#issuecomment-1874510007
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked around briefly as i never have work with this.

`alsa-card-profile` is part of pipewire, not alsa (by `find /nix -name alsa-card-profile`). One way would be patching pipewire package directly. However using `/etc/alsa-card-profile/...` should by fine too, infered from souce https://github.com/PipeWire/pipewire/blob/4ef891b047023c0380ca3fc67cce91d858ee863d/spa/plugins/alsa/acp/compat.c#L279 (Modifying anything under `/usr/` directory is always suspicious.)

And for `hdajackretask` maybe this https://discourse.nixos.org/t/fixing-audio-on-asus-strix-scar-17-g733qs/12687
