From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 06:01:21 +0000
Message-ID: <271797.rc1414918783@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1414918783
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

> ...`hello` is in the `propagatedBuildInputs` of `bar`, any derivation with `bar` in its `buildInputs` will also get `hello` as a propagated `buildInputs`. In this case this allows `foo` to call `hello` without declaring it directly in `buildInputs`...Maybe this could be its own small section, along with a graph that mirrors these derivation names.

@infinisil I have a conceptual question for you: while it is not necessary for `foo` to refer to `hello` directly in its `buildInputs`, is it not better, in terms of making the code more readable (and less surprising), for `foo` to refer to `hello` regardless? 

What I would hope for is that regardless of of how many times I duplicate mentions of a dependency across a graph, propagation logic merges these mentions so that the dependency is built only once, and then *propagated* through all downstream dependencies (as long as the build/host platforms match appropriately).

Put differently: is propagation only a matter of "syntactical convenience" (dubious, in this example, as it hides helpful information), or is it a matter of minimizing how many times a shared dependency is built?
