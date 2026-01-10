From: "andrewathalye" <andrewathalye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 10 Jan 2026 21:27:45 +0000
Message-ID: <391574.c3733572288@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-3733572288
X-GitHub-Login: andrewathalye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
libEGL warning: pci id for fd 24: 10de:1e84, driver (null)

pci id for fd 51: 10de:1e84, driver (null)
pci id for fd 64: 10de:1e84, driver (null)
libEGL warning: egl: failed to create dri2 screen
pci id for fd 64: 10de:1e84, driver (null)
pci id for fd 69: 10de:1e84, driver (null)
libEGL warning: egl: failed to create dri2 screen
```

I get these kinds of errors when launching e.g. Anki or Firefox and using Wayland. When using _X11_, video acceleration works, and the compositor itself seems to have GPU access, but only when I use seatd. If I try to use logind instead it doesn’t launch.

This is something to do with the way Nix is launching kmscon I think
