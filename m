From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Sat, 08 Feb 2025 03:15:55 +0000
Message-ID: <379807.c2644461767@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-2644461767
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation, I'm testing one [change](https://github.com/detroyejr/nixpkgs/commit/fcb7fceac7c00c0f3c0616a9a999ed29e3974126) that seems to improve playback experience. Removing some of the drivers that shipped with the flatpak seems to improve playback performance. 4k playback is noticeably smoother and `nvtop` reports that it's using more system resources. This will probably not fix the issue you're experiencing, but I thought it was worth mentioning. You can give it a try it with:

```bash
export LIBGL_DEBUG=verbose
export NIXPKGS_ALLOW_UNFREE=1
nix run --impure github:detroyejr/nixpkgs/plex-hw-cleanup#plex-desktop
````
