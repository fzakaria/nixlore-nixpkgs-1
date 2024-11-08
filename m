From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update stackage and hackage
Date: Fri, 08 Nov 2024 11:12:17 +0000
Message-ID: <354270.c2464433795@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270#issuecomment-2464433795
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems that most (if not all) of the rebuilds are caused by the use of `shellcheck` in `writeShellApplication`. I was aware of this, but perceived it as an API for external users, so I never realized it was used in nixpkgs/NixOS to this extent.

I guess we could do (some of) the following things:

- Clamp down on the use of `writeShellApplication` in nixpkgs. Executing `shellcheck` can be done in `passthru.tests` for nixpkgs, so I don't really see why it needs to be used in this way, it currently is. Even without the unfortunate situation with `haskell-updates`, this would reduce rebuild time for a lot of packages probably.
- Send `haskell-updates` to `staging`. This of course will significantly increase the time to deliver updates to packages. The 2 weeks is of course just a soft goal that's more a function of how maintenance duties have been organized. In practice, it depends on availability of maintainer and build time—sometimes it goes quicker, sometimes slower. However, downstream users are occasionally dissatisfied even with the speed we can deliver updates at the moment. A possible setup would be the following: `haskell-updates` is based on `master` so that changes can be tested with less disruptions and then merged into `staging` (or an early `staging-next`). We'd probably need to tie the automatic merges to the ones for `staging`, so that haskell-updates doesn't get ahead of staging. We'd also start being more liberal with merging low rebuild fixes into `master`.
- Extend the normal jobsets to include Haskell specific jobs and use them instead of the custom one, making `haskell-updates` a second staging. Probably infeasible as long as there are as many jobs rebuilt by Haskell changes.
