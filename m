From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Fri, 07 Mar 2025 05:12:28 +0000
Message-ID: <384099.c2705546526@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2705546526
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whitelisting packages by making them use a new attribute for the metapackage works, and is an incremental process

No, it does not solve the problem that we set out to solve: that your overlay in `nixos/nix` that replaces `pkgs.nix` (and any other such overlay) does not work on real systems.

> Making things that need a specific new version use nix_x_y works, and is an incremental process.

As mentioned above:

[Having an attribute which is *not* a specific version and thus makes the default state of downstreams to be on the latest stable nix unless it needs to be overridden] encodes a social relation of how the people who link to nix work, supported by several years of experience by Raito and I either maintaining pkgs.nix or being very close to it. That is, it ensures that the social relation with respect to pkgs.nix upgrades remains as it has for years: a new release comes out and then people upgrade all the dependents rather promptly. This social relation minimizes closure size and also gets earlier downstream testing of pkgs.nix upgrades with other software's test suites; it decreases regressions and improves QA.

That is, the second option you propose does not work for social reasons, though at least it solves the technical problem at hand at all. I am not comfortable putting my name on such a solution without a bunch of disclaimers and if I do actually do it, you will have to take full responsibility for its consequences. Pinning the current-nix-as-of-time-of-writing in several places that do not cause build failures when forgotten is directly contradictory with the demonstrated goals of maintaining nix in nixpkgs that seem to now include removing old versions quite quickly (see: 2.18 being removed some weeks after 2.24 became default). It will drag out that process of removing old versions a lot if downstreams that link to nix have no pressure to upgrade anymore by virtue of being pinned by default.

However, if you are willing to take responsibility for the unnecessary maintenance burden that will happen due to such a choice, it would in fact fix the technical problem at hand, so I am willing to make it happen.
