From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.9.0
Date: Fri, 24 Jan 2025 16:10:07 +0000
Message-ID: <367376.c2612889603@nixpkgs.nixlore.dev>
In-Reply-To: <367376@nixpkgs.nixlore.dev>
References: <367376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367376#issuecomment-2612889603
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be backported once #374850 is fixed?

I don't think so: there are some breaking changes in this release, and while they're minor, I think they mean it doesn't meet the [criteria for changes acceptable for a release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).

If you want to stay on NixOS 24.11 but use PrusaSlicer v2.9.0, I expect you'll need to use an overlay. Two options:

* Just back-apply the changes in this PR to your current nixpkgs. I have an overlay that does more-or-less this at [prusa.nix](https://github.com/me-and/nixcfg/blob/c04e6fd7a097f5c43266fb202c5e5abd3723d538/overlays/prusa.nix). That will almost certainly mean you need to build PrusaSlicer locally, which should work but will take a bunch of CPU cycles.
* Pick up this package with its current dependencies from an unstable branch. I have an overlay that does that at [prusa.nix](https://github.com/me-and/nixcfg/blob/4e65ce2239a37c218f5623c7b740811e8be2700e/overlays/prusa.nix) (to use that you'll also need the overlay at [stability.nix](https://github.com/me-and/nixcfg/blob/4e65ce2239a37c218f5623c7b740811e8be2700e/overlays/stability.nix)[^1]). That should let you download a pre-built derivation rather than needing to build locally, but you'll probably need to download a lot more because you'll also need all the dependencies from the unstable branch rather than using the ones you already have in your local Nix store.

The first of these doesn't include the fix from #374850, the second does; if you want the first approach but with that patch, or vice versa, I'll leave fixing the overlay as an exercise for the reader ;)

[^1]: From a Nix purity perspective, this overlay is _horrid_. I make no claims to it being good practice, but it _does_ provide a way to find packages from any supported Nix channel regardless of the local channel configuration.
