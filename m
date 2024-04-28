From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sun, 28 Apr 2024 22:19:32 +0000
Message-ID: <292468.c2081677806@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081677806
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From that point of view, wouldn't it make more sense to deprecate the mkDerivation rec { ... } antipattern instead?
> 
> I like that idea! Nonetheless `rec` has a long way to become really deprecated [...]

Sure, and as @eclairevoyant pointed out, it's also dependent on (many) builders being updated.
Thankfully, helpers have been submitted to make this much easier for builders' authors.

> and a truckload of people will never change to it except if the manual says it should.

The same is true of trying to remove `with lib;` etc.
I think that makes it all the more important that we focus on the most approriate idioms to uniformise everything on.

> I love the solution from [Best Practices](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) guide, but no one is ready for the elegance of self-reference yet :(

If you mean naming the attrset to refer back to its contents, this does not solve the override issue either AFAIK.

> > (lsp diagnostics)
> 
> Too dependent on tooling.

Isn't this kind of thing what we have CI for?

> A "true" solution would be a new keyword.

@AndersonTorres, could you clarify why you think a new keyword & corresponding language feature would be needed?
