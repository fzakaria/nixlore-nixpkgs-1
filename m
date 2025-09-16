From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 16 Sep 2025 22:39:40 +0000
Message-ID: <421125.c3300567600@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3300567600
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we use e.g. sbomnix / nixtract, which will gather the recursive tree of dependencies / chains. this chain can get enhanced with pURL. similar to https://nmattia.com/posts/2019-10-08-runtime-dependencies/ . this is completely different than just querying single drv.meta with nix eval and we know each leaf of the full tree

Thanks. That helps contextualize a lot. I have no issue with the approach now that I understand the context better.

> vendored dependencies / pURL for lock files / FOD are out of scope. They are not addressed with the recent CPE introduction and i don't plan to include it here as well.

Is it a potential future direction?

> > I’m skeptical that tracking by store path won’t be an administrative nightmare
> 
> nix-store-based pURL needs to get implemented within various third party systems, this was just a side reference to keep the scope / discussions separated. is reusing existing, well known pURL implementations like pkg:github or pkg:pypi a problem? Or would your doubts get resolved by having multiple pURL's? Please keep in mind that pURL main intentions are not vulnerability tracking, it is an attempt to standardize existing approaches to reliably identify and locate software packages.
> 
> > To provide feedback that’s more relevant to this design: do packages have only one identity, or can they have multiple? Specifically, should meta.identifiers.purl be a list? Is it meaningful or useful that a package be identified (for example) as pkg:github/pola-rs/polars@1.33.1 and pkg:pypi/polars@1.33.1 and pkgs/nix/polars@1.33.1?drvpath=?
> 
> lol, in between your comments, I was suggesting the same :) yes, pkgs:github and pkgs:pypi may both get used to identify the same software packages. I will propose a possiblePURLs - similar to the existing possibleCPEs. Would this reduce your doubts?

That seems fine, but it might be good for other consumers to weigh in whether that would meet the needs of or complicate their use case.
