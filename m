From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpa2nix: update to work with Emacs HEAD
Date: Fri, 29 Dec 2023 14:15:33 +0000
Message-ID: <276943.c1872122500@nixpkgs.nixlore.dev>
In-Reply-To: <276943@nixpkgs.nixlore.dev>
References: <276943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276943#issuecomment-1872122500
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Apologies, I've only opened PRs against `master` previously, but I think I understand the issue.
> > 
> > 
> > Don't feel so bad. This was a recent unwritten decision.
> 
> CONTRIBUTING.md linked in every single PR says: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds
> 
> > Furthermore, if the change causes a mass rebuild, use the appropriate staging branch instead

Usually, mass rebuilds were not about the raw counting of packages being rebuilt, but about the depth of dependency tree/graph. Yes, the most glaring effect is the red circles Github bots provide, but usually they appeared for some special packages that were situated deeper in the Nixpkgs build graph.

Softwares like Meson, Cmake or even GCC are indirect dependencies of a huge amount of different and otherwise unrelated packages. It is understandable that their mass rebuilds should be treated more carefully, since they bring profound modifications on the system as a whole.
Further, because of their deep location in this build graph, they are a bottleneck. Providing more and better machines won't reduce the build times a lot, since the bottleneck can't be built in parallel with its dependencies.

The same can't be said of Emacs. Emacs is mostly a dependency of Emacs Lisp packages, and Emacs Lisp packages are small and not useful outside Emacs itself. After Emacs being built, the Elisp packages can ideally be built in parallel.

Further, we have such a huge amount of Elisp packages because their inclusion into Nixpkgs is automated. Very few of them are handwritten. Indeed we indulge ouserlves in relying on Emacs Overlay Project to provide up-to-date versions of those Emacs Lisp packages.

Also, Emacs is not a "plumbing" package. Usually no one except developers care about if their Cmake or Meson packages are up-to-date. The same can't be said about Emacs since it is a package the users interact daily.

Because of all of those things, it was considered OK to merge Emacs changes over master.

> There is nothing recent about this, it's been the policy for years. 

The unwritten policy of merging Emacs changes over master is almost as old as, well, adisbladis contributions I suppose?

For a long amount of time, before the decision of providing precompiled Elisp packages, Emacs updates were sent to master branch. This trend continued for a very long time after that decision - indeed, I myself refactored the whole expression that builds two mainline, one experimental and two Macport releases, and absolutely no one thrown the Contributing Guide complaining about mass rebuilds.

> it's surprising to me that an ex-committer to nixpkgs would claim this is a "recent unwritten decision".

Maybe because you wasn't there?

https://github.com/NixOS/nixpkgs/pull/190706 - first time I catched Elisp updates triggering red flags
https://github.com/NixOS/nixpkgs/pull/233301 - cleanup
https://github.com/NixOS/nixpkgs/pull/235859 - cleanup round 2
https://github.com/NixOS/nixpkgs/pull/237125 - elisp packages from elpa-devel
https://github.com/NixOS/nixpkgs/pull/251472 - small cleanup

And not a single mention of "what is a mass rebuild?" from Contributing Guide. Surprising!

P.S.: since you bring my commit bit status, I lost it because I recklessly merged a mass-rebuild modification into master.

Do you think each of the modifications I did above deserves the same exact chastisement?
(Of course I don't expect an answer.)
