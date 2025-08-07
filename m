From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker: drop
Date: Thu, 07 Aug 2025 18:55:58 +0000
Message-ID: <424038.c3165374703@nixpkgs.nixlore.dev>
In-Reply-To: <424038@nixpkgs.nixlore.dev>
References: <424038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424038#issuecomment-3165374703
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idea with `bun install --yarn` is sweet, but it does add additional fragileness, besides, well, not working currently.  

> If no novel ideas are found, should we (a) hash four FODs, (b) check in huge lock file, (c) leave it and migrate the moment #414837 is merged, or (d) drop the package?

I side with option (b) as the resulting lockfile is not as huge as one might expect and this is a very acceptable reason for inclusion of such lockfile.

> [...]
> B: Gigantic lock files in nixpkgs already are a scourge since they just grow the total repo size. It may need to be done if it has to but don't expect me to support it.
> D: I don't see a reason why we should drop a perfectly functional package (even if the packaging is suboptimal). Upstream is still well maintained.

To be entirely frank, this is nixpkgs and not NUR. I am of the very strong opinion that the current FOD must go and that the FOD should not have been added. nixpkgs has (higher) standards and processes that may result in a technically working and arguably very space efficient FOD to not be included for various reasons. Not every package has to be included in nixpkgs. Our [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/11b4377c136c694a8327685e8144220d72db662b/pkgs/README.md#quick-start-to-adding-a-package) even says

> Luckily it's pretty easy to maintain your own package set with Nix, which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.

and

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

I did not mention this point in my other comments regard this package yet, but I genuinely don't see why a niche software made for Docker, that requires Docker to work, and is packages as Docker image by upstream, has to be included in nixpkgs despite packaging issues that are nixpkgs' fault.

And even when ignoring the whole "but if it's a niche of 5 people it's probably too small" policy and working towards keeping this is nixpkgs by suggesting to vendor a lockfile until some proper bun fetcher is made available, its sole maintainer says that they would effectively stop maintaining it ("but don't expect me to support it").

I do think option (d) is reasonable enough to consider. At least until there is a proper bun fetcher in nixpkgs. Though it should be noted that this package might still be too niche and I personally don't understand the benefits of having this particular package packaged outside a Dockerfile. Maybe someone else could shine some light on this. I would appreciate it.

---

I am sorry if this somehow worsens your image of nixpkgs or lowers your desire to contribute to nixpkgs. It's just that nixpkgs has a lot of issues and while yes, your FOD works and is creative, it's not how nixpkgs strives to be. If we keep this FOD, others will copy it and others will start to argue "Well look at this FOD that's in nixpkgs. Then why am I not allowed to do the same?"
