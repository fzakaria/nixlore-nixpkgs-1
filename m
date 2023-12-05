From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 05:55:03 +0000
Message-ID: <271797.rc1414914559@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1414914559
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

> ...I would think that `nativeBuildInputs` must cancel the propagation of, say, libraries that built the tool, because those may be of a different platform than what we're building in the current derivation...

@roberth I think the graph is not so much concerned with showcasing how propagation are calculated (which is handled in some detail in the next section), as much as showcasing what kind of scenario would make us identify a dependency as one that might require propagation. Does that make sense? It's a "relationship graph" rather than an information flow graph? 

(Note that the details of how propagation translates into information flow is the subject of what immediately follows the diagram.) 

The motivation for this was: I was having trouble parsing the original sentence (and initially made a mistake re: upstream/downstream). So, I was thinking "a picture is worth a thousand words". But, a formula is worth a million, so I like your suggestion (concretized by @infinisil) of using some code instead. For me at least, it is much clearer because it obviates the need for considering separately "immediate dependency" and "transitive dependency"? 

In practice, can we have a situation where a derivation receives a dependency twice? Once through `buildInputs`, and once through `propagatedBuildInputs`? Or are are there filtering steps which will generally remove such de-duplication?

So, would you both be okay with me dropping the picture, and going with the formula/code?
