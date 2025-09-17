From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Wed, 17 Sep 2025 09:50:59 +0000
Message-ID: <421125.c3302205583@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3302205583
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > vendored dependencies / pURL for lock files / FOD are out of scope. They are not addressed with the recent CPE introduction and i don't plan to include it here as well.
> 
> Is it a potential future direction?

maybe, but then someone needs to decide if the following is to get implemented. Such further discussions should get gathered in a separate issue: https://github.com/NixOS/nixpkgs/issues/443693

> A concept I have been thinking of is a new meta attribute called `vendoredDependencies`. It would be a list of attribute sets containing `pname`, `version`, `src`, and `meta`. This would be enough to check things. Though, it would be more maintenance.

I somehow miss the overall concept here and possible boundary conditions how other tools like nix-update integrate with this.
Especially the aspect about maintaining an additional "src", which contradicts with the src of the leading derivation and where vendored dependencies may already be included. IFD (loading drv.meta.purls or similar) is OK for our company, but not for nixpkgs.

I see 2 additional use cases right now:
- software which comes with vendored dependencies as part of the main derivation
- software which needs FOD to determine / download the vendored dependencies

For the 1st use case, a simple drv.meta.purls list would be sufficient but comes with extra effort for the maintainer. For the second one, no extra maintenance effort but IFD.

We should not mixing up interface, example implementations (e.g. mkpython*) and FOD implementations.
The interface for all of them is drv.meta.purl / drv.meta.purls as they dont want to know the implementation details. The implementation may like to
- rely on default drv.src.meta (e.g. pkg:github - current implementation) for drv.meta
- add one additional one on top (e.g. pkg:pypi - because CVE may get created by different entities than the maintainers, which do not know the maintainers preference to use either pkg:github or pkg:pypi)
- ignore drv.src.meta and use their custom one
- or consider vendored dependencies drv.meta.vendoredDependencies

all of them are considered by the interface (this PR). The interface needs clear boundary documentations and draw backs. Maybe a rename from purl to mainPURL and usage of drv.meta.purls by default
