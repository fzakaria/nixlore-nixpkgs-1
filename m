From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Fri, 13 Jun 2025 19:55:49 +0000
Message-ID: <415090.c2971509445@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#issuecomment-2971509445
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the commit nixos/system-path: allow users to override priority for requiredPackages exists

Ouch, apologies!
I guess my heuristic of "nothing in the PR comment -> no details in the commit either" was at fault here (and yes, that's a me problem).

> This means, if there were ever to be a conflict of paths between
`rpi-imager` and `xz`, `rpi-imager` would have a higher priority.

So, I think there are two cases where you run into this:
* if you choose a different implementation (e.g. GNU coreutils vs. uutils). Then doing `hiPrio uutils-coreutils` is IMHO the correct thing to override.
* cases like `rpi-imager` vs `xz`: IMHO these sound like a packaging bug. I'd be very curious to learn about the reason why this cannot use the `xz` from `pkgs.xz` but needs to ship its own. I think this is kind of the job of a packager to clean these things up (and in this case the primary target is NixOS where xz is available by default even).

  So for me, the motivation seems like a giant workaround for a bug.

> This is just one instance of such an error that I only happened to
notice because of a guide I was writing.

This is probably the interesting thing to discuss about: were the collisions you encountered accidental (such as the xz thing) or was there a different reason? Right now, I'm not aware of a third case which is the reason for my skepticism.

> Instead of directly assigning a derivation to `system.path`, a "dummy"
option now exists (`system.pathDrv`) which contains the initial
`system-path` derivation.


I'm wondering if adding a `environment.ignoreCollisions` (or in whatever else namespace) would be better just like we do for e.g. `environment.extraOutputsToInstall`. I don't see much of a reason to override random buildEnv-attributes and this would also mean that there are two ways now to do the exact same thing (i.e. specifying which outputs to install).
