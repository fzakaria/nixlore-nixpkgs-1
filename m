From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Wed, 29 May 2024 08:58:08 +0000
Message-ID: <315127.c2136900213@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2136900213
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ERROR]Could not connect to bumblebee daemon - is it running?

Probably you need to set up bumblebee, then use it with nixGL, see https://wiki.debian.org/Bumblebee.

Alsa install looks good, I hope it's not another Nix specific workaround on non-NixOS. To check this, you can do the same thing with glxinfo except now with alsa: `nix shell nixpkgs/nixos-unstable#alsa-utils -c alsamixer`. The [NixOS wiki for ALSA](https://nixos.wiki/wiki/ALSA) doesn't mention issues on non-NixOS.

At this point, using the AppImage version of osu! or going full NixOS seems to be easier options.

I assume you figured out a solution for the interference with your dongle, but yes those suck. I had a USB wifi receiver plugged next to my wireless mouse's dongle, and whenever I was doing heavy uploading, the mouse was stuttering hard, took me a while to figure out how they are related.
