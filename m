From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: WINEPREFIX doesn't auto upgrade due to failing timestamp check
Date: Tue, 01 Jul 2025 16:20:23 +0000
Message-ID: <321334.c3024715826@nixpkgs.nixlore.dev>
In-Reply-To: <321334@nixpkgs.nixlore.dev>
References: <321334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321334#issuecomment-3024715826
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about a wrapper shell script which stores the _path_ of wine.inf in a .update-nixpath file and runs `wineboot --update` if it doesn't match?

I think this idea goes in the right direction. I'd be slightly concerned about transferring wine prefixes from/to non-nixos machines, but maybe that's a non-issue since update is probably idempotent?

Here are a few approaches that I can think of (not all exclusive or orthogonal):

### Wrapper Script

`+` familiar for nixos devs, easy to change
`-` more wrapping; can lead to weird cornercases (see recent issue with wintricks trying to look at the binary)

### Patching wine

`+` [seems](https://gitlab.winehq.org/wine/wine/-/blob/0624408ffa1d066e8ad3d7d2e7ac127efadafb03/programs/wineboot/wineboot.c#L119-160) [doable](https://gitlab.winehq.org/wine/wine/-/blob/0624408ffa1d066e8ad3d7d2e7ac127efadafb03/programs/wineboot/wineboot.c#L1637), increases possibility of upstreaming something
`-` custom patches

### Container shenanigans (mount namespace, ...)

`+` Wine could be left unchanged
`-` Wine is already subjected to plenty of this (FHS envs), adding a layer won't make it easier to understand
`-` Would still have to transfer time stamp in nix-store, eliminating reproducability

### re-using .update-timestamp, but write nix-path to it

`-` while timestamps seem to be equality compared, they are still [parsed as long](https://gitlab.winehq.org/wine/wine/-/blob/master/programs/wineboot/wineboot.c#L137)

---

Based on these considerations, so far, I'm in favor of davidscherer's idea. Might still be worth thinking about whether wine could support something like this, in a way that benefits other distros as well ...
