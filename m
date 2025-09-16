From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 16 Sep 2025 22:07:58 +0000
Message-ID: <421125.c3300500555@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3300500555
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode

> If the purpose of a SBOM is give you information on the software you’re using, how does adding pURL as a meta attribute help accomplish that? It’s not possible to find out the complete set of dependencies from Nix. Even if the vendored dependencies issue is solved, packages can still have dependencies that are effectively invisible until the `.drv` is built.

we use e.g. sbomnix / nixtract, which will gather the recursive tree of dependencies / chains. this chain can get enhanced with pURL. similar to https://nmattia.com/posts/2019-10-08-runtime-dependencies/ . this is completely different than just querying single drv.meta with nix eval and we know each leaf of the full tree

> Even if the vendored dependencies issue

vendored dependencies / pURL for lock files / FOD are out of scope. They are not addressed with the recent CPE introduction and i don't plan to include it here as well.

> I’m skeptical that tracking by store path won’t be an administrative nightmare

nix-store-based pURL needs to get implemented within various third party systems, this was just a side reference to keep the scope / discussions separated.
is reusing existing, well known pURL implementations like pkg:github or pkg:pypi a problem? Or would your doubts get resolved by having multiple pURL's? Please keep in mind that pURL main intentions are not vulnerability tracking, it is an attempt to standardize existing approaches to reliably identify and locate software packages.

> To provide feedback that’s more relevant to this design: do packages have only one identity, or can they have multiple? Specifically, should meta.identifiers.purl be a list? Is it meaningful or useful that a package be identified (for example) as pkg:github/pola-rs/polars@1.33.1 and pkg:pypi/polars@1.33.1 and pkgs/nix/polars@1.33.1?drvpath=<etc>?

lol, in between your comments, I was suggesting the same :) yes, pkgs:github and pkgs:pypi may both get used to identify the same software packages. I will propose an optional possiblePURLs where maintainers can overrule / enhance the default drv.src.meta - similar to the existing possibleCPEs. Would this reduce your doubts?
