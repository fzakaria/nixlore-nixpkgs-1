From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 19:41:33 +0000
Message-ID: <412102.c2923328132@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2923328132
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I trust PRs that _actually_ change the docs infrastructure or transitives of the docs (rather than just docs content) would still trigger a build on the PR's `refs/pull/<>/merge`, rather than the pinned nixpkgs?

That's currently not the case, no. Not sure how we could accomplish this. We could probably look into the eval results and see whether `pkgs.nixpkgs-manual` changed. But this would also change on regular docs changes. And we run into the same problem of not being able to build it on staging / with many changes.

Maybe I underestimated the risk. If that part breaks, we will only notice after updating the pinned nixpkgs. But hydra will be broken before already.
