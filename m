From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Sun, 09 Feb 2025 21:08:05 +0000
Message-ID: <379807.c2646601616@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-2646601616
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like your system is attempting to use the driver that ships with the flatpak, but these drivers are out of date don't work with your system? The `plex-desktop-dependency-cleanup` branch might be on the right track for fixing this. We don't have to set `LIBGL_DRIVERS_PATH` like we did before and the plex debug logs tell me that OpenGL is using a more current version of mesa 24 whereas the current nixpkgs version is on mesa 21 or 22. I'm currently trying to understand why `nvidia-offload` doesn't work as it did before, but the performance is good enough that I don't really need that to work in order to get good playback performance. I'll submit a PR for this soon once we confirm this is on the right track.

You can test with:

```bash
export LIBGL_DEBUG=verbose
export NIXPKGS_ALLOW_UNFREE=1
nix run --impure github:detroyejr/nixpkgs/plex-desktop-dependency-cleanup#plex-desktop
```
