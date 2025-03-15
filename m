From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Sat, 15 Mar 2025 00:51:51 +0000
Message-ID: <384323.c2726073588@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2726073588
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchv

> r-ryantm will update an existing PR. As far as I know it checks at most 1-2 times a week.

If that's the case then yeah I think `nix-update-script` could be added back in (with the `--version=unstable` argument in). 

@liberodark add this to your PR. 

```nix
passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
```

> would be a bit better if we had a NixOS test...load in Wayland, XWayland, play an SWF and output audio.

The user interface to ruffle is backed by their rust UI abstraction over GTK3 and ALSA so I don't see the need specifically to see if it can load graphics modules because if that does happen it will be very obvious to anyone running the binary.

Playing an SWF file would be interesting though, admittedly I never looked into the format and don't know what would that entail (creating a swf file from scratch that plays audio). 

> Also, we're still not building on macOS, 

:disappointed:  that's not good, if it's an incomprehensible error like before we can try pushing this change in anyway and wait for a bug to be filed by other users so we can triage the issue.
