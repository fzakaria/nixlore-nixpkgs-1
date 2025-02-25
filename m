From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 22:54:29 +0000
Message-ID: <384099.c2683475164@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683475164
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone who maintained a downstream of pkgs.nix, specifically, a plugin, and had people update pkgs.nix, and when doing so, notice my software got broken, and pin it *without telling me*, I strongly disagree with this explicit pinning idea. What happened when this was done is that it broke `nix` on my system once it landed (and broke all my users), without me being told beforehand when I could have fixed it, and then you have pointless user facing breakage. Pinning everything linking to nix by default makes this breakage the default state for plugins. 

Upgrading pkgs.nix, at least for the plug-in use case, *must* break the build of the plugins in question so the authors have at least 48h to get fixes in and shipped without having to add themselves as maintainers of pkgs.nix or otherwise keep extremely good track of the prs upgrading it to be able to do their dependent upgrades. Anything else causes plugins to break for users due to ABI mismatch, and furthermore, a pinning solution is broken for plugins like the former nix-doc plugin which supports multiple versions of nix so pkgs.nix can be basically whatever the user wants and have it not break. 

You want the whole software suite of things linking to nix to be upgraded in lockstep, and this has been the reality of nix package maintenance in nixpkgs for several years now. It saves closure size, ensures greater behavioral consistency, has plugins work at all, and has done so successfully up to now. If a package has to drop off this train due to not being able to do a timely update, it can be *pessimized* by pinning it temporarily, but this should not be the default case.

The only part of this that doesn't work is that the attribute they're using is called pkgs.nix, which conflicts with the overlay shipped in nixos/nix itself, which breaks things as you see above.
