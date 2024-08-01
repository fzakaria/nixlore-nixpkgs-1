From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Thu, 01 Aug 2024 19:22:49 +0000
Message-ID: <295211.c2263803941@nixpkgs.nixlore.dev>
In-Reply-To: <295211@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#issuecomment-2263803941
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it would be possible to create a type for the format where you could optionally use attrsets instead of lists (for applications that does not care about order), and defer type coercion until generation or until in needs to merge with something that is already a list? I'm hoping this would let the user override freeform KDL configuration.

That sounds like a good idea, I'm just not sure exactly what would be the best way to implement that. Did you have any specific format of attrset in mind?

One option that would feel "natural" in my opinion would be to simply have the names of nodes be the keys of the attrset, but even disregarding order, that would still not work because of the fact that KDL allows multiple nodes with the same name.
I guess another option would be to group nodes of the same name under their name, and then have a list/attrset of nodes per node name?
Besides that, one could also just completely disregard the keys of the attrset (allowing completely arbitrary keys) and instead specify all the data of the nodes in the values. That would definitely be the most flexible option, but it would require the user to think of a lot of arbitrary key names (that don't ever actually end up being used in the end), which doesn't sound very intuitive either.

I'm also not entirely sure if this is actually the correct level to implement merging at, since the main job of this format is just to somehow translate Nix to KDL, and KDL simply does not have a generalizable concept of "merging" configurations.

Depending on how KDL is used in each specific module or usecase, it might very well be possible that configurations should be merged differently (e.g. simply concatenating all lists, or replacing all nodes of a specific name, or something else entirely). In these cases, it might make more sense to add custom options that do not directly translate to `formats.kdl` and instead to generate the expected Nix format for `formats.kdl` from these custom options.

I also realize that some modules might simply wish to use `formats.kdl` directly (when the expected KDL is relatively freeform and can't be translated to properly typed options) and it should still be possible to somehow properly override that. Like I said, I'm just not entirely sure how to best approach this, so any input would be welcome.
