From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 01:43:12 +0000
Message-ID: <425040.c3194847180@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3194847180
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a starter, I propose to just close these issues immediately:

I have a "package request denial" template on my saved github replies that might have been useful, at least for the five issues that are still open:

> Thanks for opening this package request. Unfortunately, in order to mitigate the unsustainable growth of unmaintained packages, Nixpkgs is no longer using package requests to coordinate new package additions.
>
> This change has the benefit of decreasing future maintainer burden on the long term, and was implemented after several contributors reached a consensus. You can read more about this on Pull Request #391926 and Issue #425040.
>
> That said, **we encourage you to [contribute](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) this package as a Pull Request yourself** - should you need any help during packaging, feel free to reach out on [Matrix](https://matrix.to/#/#dev:nixos.org) or [Discourse](https://discourse.nixos.org/c/dev/14). You are also welcome to open custom _Tracking_ issues if you would like the assistance of other volunteers in packaging a software ecosystem.

A message similar to that can be easily incorporated into the CI, I think.

I also propose that we just outright close all 1.7k package requests, not just the ones that are stale and have no comments. We should make it clear that PRs are the way to go. The issues that actually have comments in them fall into one of the following categories:

- Useful packaging insights, but which can (and should) be moved into PRs. ([Example](https://github.com/NixOS/nixpkgs/issues/124963))
- Complex package requests that eventually end up becoming support threads for users who want to use a new module before it's merged. Those threads end up derailed, and should be moved to Discourse while the actual packaging should move to a PR. ([Example](https://github.com/NixOS/nixpkgs/issues/50209))
- Tracking issues that are not actually package requests. ([Example](https://github.com/NixOS/nixpkgs/issues/81418))

> * Create an issue template for package requests.. because people will go that route.
>   * Make it very clear in that template, that the issue is not the right way to do it and provide alternatives.
> * Implement CI to auto-close these kinds of issues, if they were indeed created.

Seems like a good plan! The package request stub can be found in #434609.
