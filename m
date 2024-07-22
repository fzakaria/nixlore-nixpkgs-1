From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Mon, 22 Jul 2024 17:31:19 +0000
Message-ID: <328890.c2243467857@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2243467857
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your points are fair but also might miss my point:

> If this is run as a system service, users might be unaware of the fact that there is a service running that could, in principle, capture their keystrokes.

From what I understand, setting these capabilities in effect gives this service the ability to capture and modify all content on the device -- including those same keystrokes, so I don't think it makes a difference. With these capabilities you are basically running espanso as `setuid root`, even though the espanso team promises to be well behaved and drop privileges as soon and as low as it can.

One thing I'm unsure of is WRT multiple user-level installs; the espanso config usually goes somewhere in `~/.config`, so I'm not sure how well that would work if multiple users wanted to run their own snippets (perhaps one of the `%i`-style replacements for the user?).

Other ideas perhaps worth looking into (you may have already done this): the `CapabilityBoundingSet` systemd option seems to be how a few other packages have set `CAP_DAC_OVERRIDE`:

- https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Capabilities
- https://github.com/NixOS/nixpkgs/blob/3f8971c0e2d499dea8282e5ff16bd9c9bd2788cc/nixos/modules/services/networking/tetrd.nix#L84
- https://github.com/NixOS/nixpkgs/blob/3f8971c0e2d499dea8282e5ff16bd9c9bd2788cc/nixos/modules/services/monitoring/netdata.nix#L294
